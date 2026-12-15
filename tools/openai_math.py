"""Search the OpenAI mathematics catalogue or screen our portfolio. No model API."""

import argparse, hashlib, html, json, os, re, subprocess, sys, time
from pathlib import Path
from urllib.parse import quote, unquote

ROOT = Path(__file__).resolve().parents[1]
CACHE = ROOT / ".openai-math"
CONFIG = ROOT / "discovery"
SHA = re.compile("[0-9a-f]{40}")


def gh(route):
    return subprocess.check_output(
        [
            "gh",
            "api",
            "-H",
            "Accept: application/vnd.github.raw+json",
            "repos/openai/math/" + route,
        ],
        timeout=25,
    )


def fetch(rev, path):
    if not SHA.fullmatch(rev) or ".." in path.split("/") or path.startswith("/"):
        raise ValueError("invalid source path")
    route = "contents/" + quote(unquote(path)) + "?ref=" + rev
    if path.endswith(".pdf"):
        # gh's raw contents decoder can fail on binary bytes. Resolve blob first.
        info = (
            subprocess.check_output(
                ["gh", "api", "repos/openai/math/" + route, "--jq", ".sha"], timeout=25
            )
            .decode()
            .strip()
        )
        if not SHA.fullmatch(info):
            raise ValueError("invalid blob")
        return gh("git/blobs/" + info)
    return gh(route)


def clean(t):
    return (
        html.unescape(re.sub("<[^>]+>", "", t))
        .replace("$`", "")
        .replace("`$", "")
        .strip()
    )


def parse(catalog, readme):
    entries = {}
    sections = re.split(r'(?m)^(?:<a name="family-\d+"></a>)?\*\*(\d{3,})\. ', catalog)
    traces = dict(
        re.findall(r"\| (\d+) \| .*?\]\((reasoning_traces/[^\n]+?\.pdf)\)", readme)
    )
    for key, body in zip(sections[1::2], sections[2::2]):
        title = clean(body.partition("**")[0]).rstrip(".")
        papers = [
            {"title": clean(t), "path": p}
            for t, p in re.findall(r"&emsp;\[(.+?)\]\((preprints/[^\n]+?\.pdf)\)", body)
        ]
        if not papers or key in entries:
            raise ValueError("unrecognized family " + key)
        scope = re.search(r"\((lean/docs/[^)]+\.md)\)", body)
        entries[key] = dict(
            title=title,
            papers=papers,
            scope=scope[1] if scope else None,
            trace=traces.get(key),
            text=clean(body),
        )
    total = re.search(
        r"([\d,]+) manuscripts covering ([\d,]+) result families", catalog
    )
    if not total or (
        sum(len(r["papers"]) for r in entries.values()),
        len(entries),
    ) != tuple(int(x.replace(",", "")) for x in total.groups()):
        raise ValueError("catalogue totals mismatch")
    return entries


def save(file, obj):
    file.parent.mkdir(parents=True, exist_ok=True)
    tmp = file.with_suffix("." + str(os.getpid()) + ".tmp")
    tmp.write_text(json.dumps(obj, ensure_ascii=False, sort_keys=True) + "\n")
    tmp.replace(file)


def load(file):
    return json.loads(file.read_text())


def catalog(offline=False, refresh=False):
    file = CACHE / "catalog.json"
    old = load(file) if file.exists() else None
    if offline:
        if not old:
            raise ValueError("Run --refresh once before using --offline")
        return old
    if old and not refresh and 0 <= time.time() - old["checked"] < 86400:
        return old
    rev = gh("commits/main").decode()
    rev = json.loads(rev)["sha"]
    if not SHA.fullmatch(rev):
        raise ValueError("invalid revision")
    if old and old["revision"] == rev:
        result = old
    else:
        entries = parse(*(fetch(rev, p).decode() for p in ["CONTENTS.md", "README.md"]))
        result = dict(revision=rev, entries=entries)
    result["checked"] = time.time()
    save(file, result)
    return result


def digest(data):
    return {
        k: hashlib.sha256(json.dumps(v, sort_keys=True).encode()).hexdigest()
        for k, v in data["entries"].items()
    }


def screen(data, targets, baseline):
    hashes = digest(data)
    delta = sorted(
        k for k in hashes.keys() | baseline.keys() if hashes.get(k) != baseline.get(k)
    )
    rows = []
    for target, rule in targets.items():
        hits = {}
        for k, v in data["entries"].items():
            terms = [t for t in rule["terms"] if t.casefold() in v["text"].casefold()]
            if terms or k in rule["review"]:
                hits[k] = dict(
                    terms=terms,
                    review=rule["review"].get(k),
                    changed=k in delta,
                    title=v["title"],
                )
        rows.append(dict(target=target, candidates=hits))
    return dict(revision=data["revision"], changed=delta, portfolio=rows)


def link(rev, p):
    return "https://github.com/openai/math/blob/" + rev + "/" + p if p else None


def read_source(rev, path, offline):
    folder = CACHE / rev
    key = hashlib.sha256(path.encode()).hexdigest()
    file = folder / (key + ".txt")
    if not file.exists():
        if offline:
            raise ValueError("source has not been indexed locally: " + path)
        raw = fetch(rev, path)
        if path.endswith(".pdf"):
            raw = subprocess.run(
                ["pdftotext", "-", "-"],
                input=raw,
                stdout=subprocess.PIPE,
                check=True,
                timeout=60,
            ).stdout
        folder.mkdir(parents=True, exist_ok=True)
        tmp = folder / (key + "." + str(os.getpid()) + ".tmp")
        tmp.write_bytes(raw)
        tmp.replace(file)
    return file.read_text()


def details(data, k, offline, index):
    r = data["entries"][k]
    rev = data["revision"]
    result = dict(
        id=k,
        title=r["title"],
        papers=[link(rev, p["path"]) for p in r["papers"]],
        scope=link(rev, r["scope"]),
        trace=link(rev, r["trace"]),
    )
    if r["scope"]:
        scope = read_source(rev, r["scope"], offline)
        result["scope_text"] = (
            scope.split("## Scope")[-1].split("## Comparator")[0].strip()
        )
        result["statements"] = [
            link(rev, "lean/ComparatorChallenges/" + p)
            for p in re.findall(r"\(\.\./ComparatorChallenges/([^)]*\.lean)\)", scope)
        ]
    if index:
        if not 1 <= index <= len(r["papers"]):
            raise ValueError("paper index out of range")
        text = read_source(rev, r["papers"][index - 1]["path"], offline)
        result["headings"] = [
            dict(
                page=i,
                url=result["papers"][index - 1] + "#page=" + str(i),
                heading=line[:180],
            )
            for i, page in enumerate(text.split("\f"), 1)
            for line in page.splitlines()
            if re.match(
                r"^(?:Theorem|Lemma|Proposition|Corollary|Claim) [\w.]+(?: \([^)]*\))?\.",
                line,
            )
        ]
    return result


def run():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("terms", nargs="*")
    p.add_argument("--family")
    p.add_argument(
        "--paper", type=int, help="1-based PDF within family, extract numbered headings"
    )
    p.add_argument(
        "--trace",
        action="store_true",
        help="Find pages in the published research summary",
    )
    p.add_argument("--screen", action="store_true")
    p.add_argument("--offline", action="store_true")
    p.add_argument("--refresh", action="store_true")
    p.add_argument("--json", action="store_true")
    p.add_argument("--brief", action="store_true")
    a = p.parse_args()
    if (
        a.offline
        and a.refresh
        or a.paper is not None
        and (not a.family or a.paper <= 0)
    ):
        p.error("use --paper with --family, and choose either --offline or --refresh")
    if a.trace and (not a.family or a.paper):
        p.error("use --trace with --family and without --paper")
    data = catalog(a.offline, a.refresh)
    rev = data["revision"]
    if a.screen:
        result = screen(
            data,
            load(CONFIG / "portfolio.json"),
            load(CONFIG / "baseline.json")["hashes"],
        )
        save(CACHE / "screen.json", result)
        if not a.json:
            print(
                rev,
                len(result["portfolio"]),
                "leads. Family changes:",
                result["changed"],
            )
            for row in result["portfolio"]:
                ids = [
                    k
                    for k, v in row["candidates"].items()
                    if not a.brief or v["changed"]
                ]
                if ids:
                    print(row["target"], *ids)
            return
    elif a.family:
        k = a.family.zfill(3)
        if k not in data["entries"]:
            p.error("unknown family")
        result = details(data, k, a.offline, a.paper)
        if a.trace:
            path = data["entries"][k]["trace"]
            if not path:
                p.error("no published trace linked for this family")
            pages = read_source(rev, path, a.offline).split(chr(12))
            result["trace_pages"] = [
                i
                for i, page in enumerate(pages, 1)
                if page.strip()
                and all(term.casefold() in page.casefold() for term in a.terms)
            ]
        if a.terms and a.paper:
            result["headings"] = [
                h
                for h in result["headings"]
                if all(t.lower() in h["heading"].lower() for t in a.terms)
            ]
    else:
        rows = [
            dict(
                id=k,
                title=v["title"],
                scope=link(rev, v["scope"]),
                trace=link(rev, v["trace"]),
                papers=len(v["papers"]),
            )
            for k, v in data["entries"].items()
            if all(t.casefold() in v["text"].casefold() for t in a.terms)
        ]
        result = dict(revision=rev, matches=rows)
        if not a.json:
            print(rev, len(rows), "candidate families")
            for row in rows[: 10 if a.brief else None]:
                print(row["id"], row["title"])
            return
    print(json.dumps(result, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    try:
        run()
    except (OSError, ValueError, subprocess.SubprocessError, KeyError) as exc:
        sys.exit("OpenAI math discovery failed: " + str(exc))
