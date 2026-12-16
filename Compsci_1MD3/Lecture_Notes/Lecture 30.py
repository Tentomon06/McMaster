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
    


def contains(s:str, char:str)-> bool:
    """
    Return whether char is in s
    
    >>> contains("abcdefg", "e")
    True
    >>> contains("abcdefg", "z")
    False
    """
    i = 0
    while i < len(s):
        if s[i] == char:
            return True
        i += 1
    return False
                  

def reverse(s:str) -> str:
    """
    Reverses the characters in a string

    >>> reverse("abc")
    "cba"
    """
    return s[::-1]
