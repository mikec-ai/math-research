"""Combine the inequalities proved separately in the R6 notes."""
from fractions import Fraction as F


def combine():
    # Inputs: periodic profile, bridge gain and trace gain at b=0.94.
    p = F('.40369')/4 + F('.00839')
    tail = F('.31055') - F('.00537')**2/(2*F('.01971'))
    assert 1-tail > F('.69018') and 1-p < F('.89069')
    assert 1+p-2*tail > F('.48967')
    # Upper estimate from the reciprocal constraint in real-r6.md.
    a, b = F('3.2'), F('1.47')
    c = 2*b + a*a - 2*a*b*F('1.59529') + b*b*F('2.773')
    e = 2*b+(a+2*b)**2
    assert (c+e*(1-p))/(2*a-F('1.5')+e) < F('.88629')
    print('Conditional pole interval (0.69018, 0.89069), real (0.48967, 0.88629)')


if __name__ == '__main__':
    if not __debug__:
        raise SystemExit('Run without -O')
    combine()
