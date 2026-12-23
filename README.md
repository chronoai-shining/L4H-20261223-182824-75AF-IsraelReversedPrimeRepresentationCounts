# Counting representations by a prime and a reversed prime

## Original statement

For a positive integer $r$, let $R(r)$ be the integer obtained by reversing its usual decimal digits. For $n\ge1$, let $a(n)$ count ordered pairs $(p,q)$ with $p+q=n$, where $p$ is prime and $q=R(r)$ for some prime $r$. The number $q$ need not be prime. Equal summands are allowed.

For each positive $n$, the list of admissible first summands in increasing order is exactly the list of primes $p<n$ in increasing order for which $n-p$ does not end in zero and $R(n-p)$ is prime.

The counts $a(1),\ldots,a(99)$ are given below in row order.

$0,0,0,1,2,1,2,2,2,3,0,2,2,3,2,5,1$

$5,4,4,3,4,1,5,2,3,2,3,1,4,2,2,4,6$

$2,6,4,3,5,6,2,6,4,5,6,4,2,7,3,5,4$

$3,2,7,4,3,4,4,1,5,4,2,4,5,1,5,2,3$

$4,3,1,5,4,6,7,7,3,10,4,4,7,5,2,9,5$

$5,5,4,2,8,4,5,6,6,4,8,5,5,7$

For $22$ the complete list of pairs is $(5,17),(11,11),(17,5),(19,3)$.

## Source or original work

Robert Israel gave the counts, the Maple program and the example in A391563. Michel Marcus and Michael S. Branicky supplied the digit tests in PARI and Python. I state the test as equality of two lists of first summands.

## Definitions and assumptions

Use base ten without padding. Count each ordered pair once. The digit test applies for every positive $n$. The displayed counts stop at $99$.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Sums of a prime and the decimal reversal of a prime

https://raw.githubusercontent.com/oeis/oeisdata/9b59c758280f870fb681f548fc4827e5ee2fc91c/seq/A391/A391563.seq

Paper 6b2c08a648baa47a9b8b5617 / 3 / root

SHA-256: bcd8b8d9438108f5acdac5d3aa72df3b920e89c0903fc241075adcbb97f83ce8

Robert Israel, OEIS A391563, revision forty eight, lines two through five, the initial counts and representation rule. Line eight gives the example. The tests in the programs on lines twenty four and twenty seven give the second description of the count.

%S A391563 0,0,0,1,2,1,2,2,2,3,0,2,2,3,2,5,1,5,4,4,3,4,1,5,2,3,2,3,1,4,2,2,4,6,
%T A391563 2,6,4,3,5,6,2,6,4,5,6,4,2,7,3,5,4,3,2,7,4,3,4,4,1,5,4,2,4,5,1,5,2,3,
%U A391563 4,3,1,5,4,6,7,7,3,10,4,4,7,5,2,9,5,5,5,4,2,8,4,5,6,6,4,8,5,5,7
%N A391563 a(n) is the number of ways to write n = p + q where p is prime and q is the reverse of a prime.
%C A391563 Conjecture: a(n) >= 1 for n >= 12.
%H A391563 Robert Israel, <a href="/A391563/b391563.txt">Table of n, a(n) for n = 1..10000</a>
%e A391563 a(22) = 4 because 22 = 5 + 17 = 11 + 11 = 17 + 5 = 19 + 3 where 5, 11, 17 and 19 are prime and 17, 11, 5 and 3 are the reverses of primes 71, 11, 5 and 3.
%p A391563 rev:= proc(n) local L,i;
%p A391563       L:= convert(n,base,10);
%p A391563       add(L[-i]*10^(i-1),i=1..nops(L))
%p A391563 end proc:
%p A391563 P:= select(isprime,[2,seq(i,i=3..1000,2)]):
%p A391563 revP:= sort(map(rev,P)):
%p A391563 nP:= nops(P):
%p A391563 V:= Vector(1000):
%p A391563 for i from 1 to nP do
%p A391563   for j from 1 to nP do
%p A391563      v:= P[i]+revP[j];
%p A391563    if v > 1000 then break fi;
%p A391563      V[v]:= V[v]+1
%p A391563 od od:
%p A391563 convert(V,list);
%o A391563 (PARI) a(n) = my(nb=0); forprime(p=2, n, my(k=n-p); if ((k%10) && isprime(fromdigits(Vecrev(digits(k)))), nb++);); nb; \\ _Michel Marcus_, Feb 26 2026
%o A391563 (Python)
%o A391563 from sympy import isprime, primerange
%o A391563 def a(n): return sum(1 for p in primerange(2, n) if (q:=n-p)%10 and isprime(int(str(q)[::-1])))
%o A391563 print([a(n) for n in range(1, 100)]) # _Michael S. Branicky_, Feb 26 2026
