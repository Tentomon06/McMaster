"""
#1.what does this evaluate to?
not((a or b) and not(b or (not a) or (not b)))

"""
#2. Complete the functions
def is_even(x):
    if x%2 == 0:
        return ("true")
    else:
        return ("false")



def is_multiple_of_three(x):
   if x%3 == 0:
       return ("true")
   else:
       return ("false")

def eligible_for_coop(gpa, year, taken_1MD3, paid_fee):
    if year != 1 or 4 and (gpa <= 10 or taken_1MD3 = 1) or (gpa <= 10 or paid_fee = 1):
        return ('true');


    

"""

#3. Complete the function
def eligible_for_coop(gpa, year, taken_1MD3, paid_fee):
    ''' Returns True if the student is not in first year or fourth, and two of the
    following conditions are True
    1) They have taken CS1MD3
    2) They have paid their coop fee
    3) Their GPA is 10 or higher
    '''
    
    return #TODO


#4. What does the combination of these functions return?
def f(x, y):
    z = x + y
    return g(z, y)


def g(y, z):
    x = 2*z - y
    return h(x - 3, z, y) + h(z, y, y)


def h(x, y, z):
    return x + 3*y - z

"""



