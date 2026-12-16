"""Exhaustive fixed-multiplier sanity check for the capped rank certificate.
Run with standard Python 3.10+ without -O. Enumeration factors are used only
to generate the test population. Each probe receives the product alone.
"""
from collections import Counter
from itertools import combinations
from math import gcd, isqrt

def primes(y):
    return [p for p in range(2,y+1) if all(p%d for d in range(2,isqrt(p)+1))]

def twice_P(t,m):
    return 2*max(m-1,0)+sum(max(m-2**j,0) for j in range(1,t+1))

def combine(x,y,u,v):
    z={i:u*b for i,b in x.items()}
    for i,b in y.items():
        z[i]=z.get(i,0)-v*b
        if not z[i]:del z[i]
    return z

def dependency(rows,L,N):
    piv={}
    for i,(j,row) in enumerate(rows):
        f=row.copy(); coeff={i:1}
        while f:
            k=min(f)
            if k not in piv:
                piv[k]=(f,coeff);break
            old,mu=piv[k]
            u,v=old[k],f[k]
            d=gcd(u,v)
            f=combine(f,old,u//d,v//d)
            coeff=combine(coeff,mu,u//d,v//d)
            d=gcd(*coeff.values())
            if d>1:
                f={h:z//d for h,z in f.items()}
                coeff={h:z//d for h,z in coeff.items()}
        else:
            labels=Counter()
            for l,b in coeff.items():labels[rows[l][0]]+=b
            if not any(labels.values()):continue
            assert sum(coeff.values())==0
            assert all(sum(b*rows[z][1].get(p,0) for z,b in coeff.items())==0
                       for p in set().union(*(row for _,row in rows)))
            E=abs(sum(d*L**j for j,d in labels.items()))
            assert E>0 and pow(2,E,N)==1
            return E
    raise AssertionError('Predicted rank gain is missing')

def check(N,J,B=47,U=63,K=2,limit=251,detail=False):
    small=primes(B)
    aux=[p for p in primes(limit) if p>max(U,B)]
    v=len(aux);r=len(small)
    pairs={x*y:(x,y) for x,y in combinations(aux,2)}
    assert all(gcd(N,p)==1 for p in aux+small)
    H=2+(U*N).bit_length()
    L=N
    while L<=2*(r+v+1)*H**(r+v+1):L*=N
    w=2;seen={};S=0;rows=[];active=0
    for j in range(1,J+1):
        w=pow(w,L,N)
        if w in seen:
            assert pow(2,L**j-L**seen[w],N)==1
            return {'period':1}
        seen[w]=j; used=set();hits=0
        for ell in range(U):
            x=w+ell*N
            factors={}
            for d in small:
                while x%d==0:
                    x//=d
                    factors[d]=factors.get(d,0)+1
            if x not in pairs:continue
            u,b=pairs[x]
            assert u not in used and b not in used
            used.update([u,b])
            factors[u]=factors[b]=1
            rows.append((j,factors))
            hits+=1
            if hits==K:break
        S+=hits
        active+=int(hits>0)
    old=S>r*K and 2**(2*(S-r*K))>(2*v)**v
    cap=4*(S-r*K)>twice_P((2*K-1).bit_length(),2*v)
    basic=active>v+r
    if cap:
        E=dependency(rows,L,N)
        if detail:
            print('N',N,'J',J,'K',K,'r',r,'v',v,'S',S,'active',active)
            print('  twice_P',twice_P((2*K-1).bit_length(),2*v),'bits(E)',E.bit_length())
            u=E//(E&-E)
            while u<=E:
                divisor=gcd(pow(2,u,N)-1,N)
                if 1<divisor<N:
                    print('  verified divisor',divisor)
                    break
                u*=2
    return dict(distinct=1,coarse=int(old),capped=int(cap),basic=int(basic),
                extra=int(cap and not basic and not old))

if __name__=="__main__":
    if not __debug__:raise SystemExit('Run without -O')
    print(check(2407453,160,137,137,8,1395,True))
    for J in (100,180):
        total=Counter()
        for p,q in combinations(primes(1024),2):
            if q<2*p and (p*q).bit_length()==18:
                total.update(check(p*q,J))
        print('J',J,'total',sum(total[k] for k in ('distinct','period')))
        print('  ',dict(sorted(total.items())))
