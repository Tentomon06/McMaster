def invert (d):
    inverted = {}
    for key in d:
        if d[key] not in inverted:
            inverted[d[key]]=[key]
        else:
            inverted[d[key]].append(key)
    return inverted

# {1:2, 4:5, 6:2} -> {2: [1,6], 4:[5]}

#Black box testing
#white box testing
#int = 0, 1, neg, pos
#string = "", len(1), long strings
#list = [],singleton, longer list
#dict. = {}, singleton, multiple

#selection sort
#L = [5,3,6,2,9,1]
#finding the smallest value in unsorted and moving to sorted
#-> [1,3,6,2,9,5]->[1,2,6,3,9,5]->[1,2,3,6,9,5]-> [1,2,3,5,9,6]
#-> [1,2,3,5,6,9]

#insertion sort
#L = [5,3,6,2,9,1]
#move next number into sorted section, swap if smaller
#-> [3,5,6,2,9,1]-> [3,5,6,2,9,1]-> [2,3,5,6,9,1]-> [2,3,5,6,9,1]
#-> [1,2,3,5,6,9]

#bubble
#L = [5,3,6,2,9,1]
#we look at two values and swap them if necessary
#->[3,5,6,2,9,1]->

def bubble_sort(L):
    for i in range(len(L)):
        for j in range(len(L)-1):
            if L[j] > L[j+1]:
                L[j], L[j+1] = L[j+1], L[j]
            print(L,i,j)

#recursion - define a function in terms of itself

def fact(n):
    if n<=1:
        return 1
    if n>1:
        return n*fact(n-1)

#fact(3)-> return 3*fact(2) = 6
    #fact(2)-> return 2*fact(1)
        #fact(1) ->return 1

def is_palindrome(s):
    if len(s)<=1:
        return True
    return s[0]==s[-1] and is_palindrome(s[1:-1])
#is_palindrome("tacocat") -> return True and is_palindrome("acoca")
    #is_palindrome("acoca") -> return True and is_palindrome("coc")
        #is_palindrome("coc") -> return True and is_palindrome("o")
            #is_palindrome("o")-> True

    
