# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Counting representations by a prime and a reversed prime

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
