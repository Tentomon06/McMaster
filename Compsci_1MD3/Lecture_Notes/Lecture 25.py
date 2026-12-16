from typing import Dict, List

def absolute(x: int)-> int:
    """
    >>> absolute(10)
    10
    >>> absolute(-12)
    12
    >>> absolute(0)
    0
    >>> absolute(1)
    1
    >>> absolute(-1)
    1
    >>> absolute(5)
    6
    """
    
    if x < 1:
        return -x
    return x



def insert_after(L:List[int], value1:int, value2:int) -> None:
    """
    Inserts value2 after every occurence of value1 in L.
    
    >>> L = [1,2,3]
    >>> insert_after(L,2,4)
    >>> L
    [1, 2, 4, 3]
    
    >>> L = [3,3,3]
    >>> insert_after(L,3,10)
    >>> L
    [3, 10, 3, 10, 3, 10]

    >>> L = [1,2,4]
    >>> insert_after(L,3,10)
    >>> L
    [1, 2, 4]

    >>> L = [1,3,4]
    >>> insert_after(L,3,3)
    >>> L
    [1, 3, 3, 4]

    """
    i = 0
    while i<len(L):
        if L[i]==value1:
            L.insert(i+1, value2)
            i+=1
        i+=1   

 
        
if __name__ == '__main__':
    import doctest
    doctest.testmod()


