from typing import List


def fact(n:int) -> int:
    """
    Returns n!

    >>> fact(0)
    1
    >>> fact(1)
    1
    >>> fact(12)
    479001600
    """
    if n <=1:
        return 1
    if n >1:
        return n*fact(n-1)





def fib(n: int)-> int:
    """
    Returns the nth Fibonacci number

    >>> fib(1)
    1
    >>> fib(0)
    0
    >>> fib(15)
    610
    """
    if n == 0:
        return 0
    elif n == 1:
        return 1
    elif n == 2:
        return 1
    else:
        return fib(n-1) + fib(n-2)


