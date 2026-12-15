"""Use the local sieve, replacing the final polynomial with binomial arithmetic."""
from fractions import Fraction
from math import comb
from pathlib import Path
from runpy import run_path


def equal(n, j, d, b, c):
    if j <= 1500:
        return comb(n, j)+comb(n, j-d) == comb(n, j-b)+comb(n, j-c)
    ratios = [Fraction(1)]
    for i in range(d):
        ratios.append(ratios[-1]*(j-i)/(n-j+i+1))
    return 1+ratios[d] == ratios[b]+ratios[c]


def main():
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    boxes = run_path(str(Path(__file__).resolve().parents[1]/"local"/"screen.py"))["boxes"]
    seen = set()
    for z in range(1, 40):
        before = len(seen)
        for d, _, b, _, c, _, j, top in boxes((1<<z)+1, (2<<z)-1):
            for x in range(j, top+1):
                point = (2*x+d-b-c, x, d, b, c)
                assert point not in seen
                assert not equal(*point), point
                seen.add(point)
        if len(seen) > before:
            print(f"Band {z} tested {len(seen)-before} distinct cases.", flush=True)
    print(f"All {len(seen)} survivors rejected. Largest j was {max(s[1] for s in seen)}.")


if __name__ == '__main__':
    main()
