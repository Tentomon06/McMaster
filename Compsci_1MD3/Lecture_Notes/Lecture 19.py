
from typing import List

def max_row_sum(m: List[List[int]]) -> int:
    """
    Checks the sum of all the rows in m, and returns the max value.
    Assume all non-empty rows sum to something greater than 0

    >>> max_row_sum([[4, -1, 7], [5, 10, -2], [0, 5, 6]])
    13
    >>> max_row_sum([])
    0
    >>> max_row_sum([[-5, 7, 1], []])
    3
    """
    max_sum=0

    for i in range(len(m)):
        row_sum=0
        for j in range(len(m[i])):
            row_sum = row_sum + m[i][j]
        if row_sum>max_sum:
            max_sum=row_sum
            max_sum = max(row_sum,max_sum)

    return max_sum

    row_sums = []
    for l in m:
        for s in l:
            list_sum = 0
            for s in l:
                list_sum += s
            row_sums.append(list_sum)
        return max(row_sums)


def col_sums(lst: List[List[int]]) -> List[int]:
    '''Return a new list that contains the sum of each column in lst. 
    (Consider lst to be a matrix where each element is a row.) 
    Assumption: All elements in lst are of the same length.

    >>> col_sums([[5, 10, 15], [1, 2, 3]])
    [6, 12, 18]
    
    >>> col_sums([[-5, 44], [100, -333]])
    [95, -289]

    >>> col_sums([[], []])
    []
    
    >>> col_sums([])
    []
    '''
    ans = []

    for i in range(len(lst[0])):
        total = 0
        for j in range(len(lst)):
            total = total + lst[j][i]

        ans.append(total)
    return ans

        
    return #TODO
