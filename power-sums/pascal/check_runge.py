"""Exercise the exact cutoff, without enumerating all rows under the bound."""
from runge import cutoff

for d in range(3,9):
    for a in range(2,d):
        for c in range(1,min(a,d-a+1)):
            upper=cutoff(d,a,c)
            if upper<d or (d,a,c)==(3,2,1) and upper<7 or (d,a,c)==(5,3,1) and upper<21:
                raise ValueError('invalid cutoff')
            print(d,a,c,upper,flush=True)
