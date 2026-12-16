"""
Good sorting algorithms
- merge sort
- quick sort
- heap sort

bad sorting algorithms
- bubble (worst)
- insertion sort
L = [5,1,9,3,4] -> [1,5,9,3,4] -> [1,5,3,9,4] -> [1,3,5,9,4]-> [1,3,5,9,4]->
[1,3,5,4,9]->[1,3,4,5,9]
- selection sort
L = [5,1,9,3,4] -> L = [1,5,9,3,4] -> L =[1,3,9,5,4] -> L=[1,3,4,5,9]
"""

from typing import List
import random

def create_random_list(length, max_value):
    L = []
    for _ in range(length):
        L.append(random.randint(0, max_value))
    return L


def find_min_index(L,i):
    """
    Return the index of the smallest number starting from index i
    
    >>>find_min_index([8,2,4,11],0)
    1
    >>>find_min_index([8,2,4,11],2)
    2
    """
    min_index = i
    min_value = L[i]

    for j in range(i,len(L)):
        if L[j]<min_value:
            min_index = j
            min_value = L[j]
    return min_index
    

def selection_sort(L):
    for i in range(len(L)):
        min_index = find_min_index(L,i)
        L[i],L[min_index] = L[min_index],L[i]
        print(L)

def insert_into(L,i):
    """
    >>> L = [2,3,4,1,5]
    >>> insert_into(L,3)
    >>> L
    [1,2,3,4,5]
    >>> L = [2,3,4,1,5]
    >>> insert_into(L,2)
    >>> L
    [2,3,4,1,5]
    """

    while i>0:
        if L[i]<L[i-1]:
            L[i],L[i-1]=L[i-1],L[i]
        i = i-1
    
def insertion_sort(L):
    for i in range(len(L)):
        insert_into(L,i)
        print(L)   
        
    





















"""
# ========================================================
    
       
def system_sort(L: List[int]) -> None:
    '''
    Sort the items in L in non-descending order.
    '''
    L.sort()

   
if __name__ == "__main__":
    from timing import time_listfunc
    bubble, insertion, selection, quick, system = [], [], [], [], []
    x = []

    for n in range(100, 500, 100):
        x.append(n)
        #bubble.append(time_listfunc(bubble_sort, n, 1))
        #insertion.append(time_listfunc(insertion_sort, n, 1))
        selection.append(time_listfunc(selection_sort, n, 1))
        #quick.append(time_listfunc(quicksort, n, 1))
        system.append(time_listfunc(system_sort, n, 10))
        
    #plot.plot(x, bubble, label = "bubble")
    #plot.plot(x, insertion, label = "insertion")
    plot.plot(x, selection, label = "selection")
    plot.plot(x, system, label = "system")
    plot.legend()
    plot.show()

"""





