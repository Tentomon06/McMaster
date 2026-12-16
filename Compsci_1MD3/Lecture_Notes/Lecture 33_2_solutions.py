"LIFO -> last in first out"

def push(stack, x):
    return stack + [x]



def pop(stack):
    return stack [:-1]



def top(stack):
    return stack [-1]



def remove_bottom(s):
    """
    return a version of s, with the bottom element removed (implement recursively)

    >>> remove_bottom([1,2,3,4])
    [2, 3, 4]
    >>> remove_bottom([5])
    []
    """
    if len(s)<=1:
        return []

    #return remove_bottom(s[:-1])+[top(s)]
    return push(remove_bottom(pop(s)),top(s))
"""
push(remove_bottom([1,2,3]),[4])-> push([2,3],[4]) -> [2,3,4]
push(remove_bottom([1,2]),[3])-> push([2],[3])
push(remove_bottom([1]),[2])-> push([],[2])
"""






def pop_at(stack, i):
    return






