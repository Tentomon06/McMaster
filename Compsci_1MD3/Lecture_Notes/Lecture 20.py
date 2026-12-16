
from typing import List

"""
You are managing a class project, where students form groups and are represented
by their student number.

We need to figure out some criteria for this group such as group size, all students
are in a group, no student is in two groups, no one who isn't in the class is in a
group

1) group size: 5
2) all students in a group
3) no students in more than one group
4) no one who isn't in the class in the groups

"""
def is_ok(group_list: List[List[int]], class_list: List[int]) -> bool:
    '''Return True iff every student in class_list is in exactly one group 
    according to group_list.

    


    '''
    for group in group_list:
        if not (len(group)==5):
            return False
    for student in class_list:
        if student in class_list:
            if count (group_list, student) !=1:
                return False
    for group in group_list:
        ffor student in group:
            if not student in class_list:
                return False
    for group in group_list:
        if has_duplicate(group):
            return False
    return True
                
    


def count(group_list: List[List[int]], student: int) -> int:
    """
    Return the number of groups student is in within the group list

    >>> count([[1,2], [3,4]], 4)
    1
    >>> count([[1,4], [3,4]], 4)
    2
    >>> count([[1,2], [3,4]], 5)
    0
    """
 
    total = 0

    for group in group_list:
        if student in group:
            total += 1
    return total





def has_duplicate(L:List[int]) -> bool:
    """
    Returns true if there are duplicate entries of student
    """
    

    for num in L:
        count = 0
        for other_num in L:
             if num == other_num:
                 count += 1
        if count>1:
            return true
        




















          
