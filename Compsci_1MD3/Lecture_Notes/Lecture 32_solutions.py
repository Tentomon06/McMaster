
def hanoi(n, source, spare, destination):
    if n == 1:
        print("Move a disk from peg " + source + " to peg " + destination)
    else:
      #  print(source, spare, destination)
        hanoi(n-1,source, destination, spare)
      #  print(source, spare, destination)
        print("Move a disk from peg " + source + " to peg " + destination)
        hanoi(n-1, spare, source, destination)
      #  print(source, spare, destination)







def sum_rec(L):
    """
    Returns the sum of all numbers in L, recursively

    >>> sum_rec([1,2,3])
    6
    >>> sum_rec([])
    0
    >>>sum_rec([4])
    4
    """
    if len(L)<=1:
        return L[0]
    return L[0]+sum_rec(L[1:])






def count_rec(L, value):
    """
    Returns the number of occurences of value in L

    >>> count_rec([1,2,3], 2)
    1
    >>> count_rec([1,2,3], 4)
    0
    >>> count_rec([4,2,4], 4)
    2
    """
    if L == []:
        return 0
    if L[0] == value:
        return 1 + count_rec(L[1:],value)
    return count_rec(L[1:],value)
    
    




    

def mystery(L):
    if len(L) <= 1:
        return L
    x = L[0]
    a, b = [],[]
    for num in L[1:]:
        if num < x:
            a.append(num)
        else:
            b.append(num)
    return mystery(lower) + [x] + mystery(higher)












