#Assume a flat tax
def calc_tax(income, tax_rate):
    return income*tax_rate


def after_tax_income(income, tax_rate):
    return income - (income*tax_rate)



def gross_income(after_tax_income, tax_rate):
    return (after_tax_income)/(1-(tax_rate))



#Assume a flat tax, but the first $10,000 made is tax free
def calc_tax2(income, tax_rate):
    return max(income-10000,0)*tax_rate



















#Adults eat 3 slices each, children eat 1 slice each, a pizza has 8 slices
def pizzas_to_order(adults, children):
    x =(adults*3)+(children*1)
    if x>8:
        return x/8
    if x<=8:
        return 1;
"""




def pizzas_to_order(adults,children):
    x = ((adults*3)+(children*1))/8
    print (x, x//1);





"""


"""



"""
    





    
