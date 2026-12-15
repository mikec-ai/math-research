"""Compile and check the complete balanced-span sieve and its positive control."""
from pathlib import Path
import subprocess
import tempfile


def run():
    with tempfile.TemporaryDirectory() as tmp:
        exe = Path(tmp) / 'pascal'
        subprocess.run(['c++', '-O3', '-std=c++17', Path(__file__).with_name('sieve.cpp'),
                        '-o', exe], check=True)
        control = subprocess.check_output([exe, 'control'], text=True)
        actual = [tuple(map(int, row.split())) for row in control.splitlines()]
        expected = []
        for a, b in [(1, 1), (1, 2), (2, 2)]:
            d = a + b
            for z in range(d, 100*d*d):
                j = (z*z-z)//2
                if j >= d:
                    expected.append((a, b, z*z-d, j))
        if sorted(actual) != expected:
            raise ValueError('control mismatch', len(actual), len(expected))
        print(len(actual), 'control hits, all expected')
        if subprocess.check_output([exe]):
            raise ValueError('residual candidates require individual checking')
        print('No residual candidates through span 32.')


if __name__ == '__main__':
    run()
