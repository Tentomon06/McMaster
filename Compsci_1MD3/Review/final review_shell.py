Python 3.11.5 (v3.11.5:cce6ba91b3, Aug 24 2023, 10:50:31) [Clang 13.0.0 (clang-1300.0.29.30)] on darwin
Type "help", "copyright", "credits" or "license()" for more information.
>>> d = {}
>>> d["Alice"]="Bob"
>>> d
{'Alice': 'Bob'}
>>> d["Mark"]="Emma"
>>> d
{'Alice': 'Bob', 'Mark': 'Emma'}
>>> for key in d:
...     print(key)
... 
...     
Alice
Mark
>>> d["Alice"]="Danika"
>>> d
{'Alice': 'Danika', 'Mark': 'Emma'}
>>> d["Alice"]=["Bob"]
>>> d["Alice"]="Danika"
>>> d
{'Alice': 'Danika', 'Mark': 'Emma'}
>>> d["Alice"]=["Bob"]
>>> d
{'Alice': ['Bob'], 'Mark': 'Emma'}
>>> d["Alice"].append("Danika")
>>> d
{'Alice': ['Bob', 'Danika'], 'Mark': 'Emma'}
>>> d[1.4]="Hello"
>>> d[True]=False
>>> t = ("one","two",3,False)
>>> t
('one', 'two', 3, False)
>>> d[t]= True
>>> d
{'Alice': ['Bob', 'Danika'], 'Mark': 'Emma', 1.4: 'Hello', True: False, ('one', 'two', 3, False): True}
>>> 
= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/final review.py

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/final review.py
invert({1:2, 4:5, 6:2})
Traceback (most recent call last):
  File "<pyshell#23>", line 1, in <module>
    invert({1:2, 4:5, 6:2})
  File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/final review.py", line 7, in invert
    inverted[d[key]].append(key)
AttributeError: 'int' object has no attribute 'append'

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/final review.py
invert({1:2, 4:5, 6:2})
d
Traceback (most recent call last):
  File "<pyshell#25>", line 1, in <module>
    d
NameError: name 'd' is not defined. Did you mean: 'id'?
d = {1:2, 4:5, 6:2}
invert(d)
d
{1: 2, 4: 5, 6: 2}

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/final review.py
d = {1:2, 4:5, 6:2}
invert(d)
{2: [1, 6], 5: [4]}

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/final review.py
bubble_sort([5,3,6,2,9,1])
Traceback (most recent call last):
  File "<pyshell#31>", line 1, in <module>
    bubble_sort([5,3,6,2,9,1])
  File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/final review.py", line 38, in bubble_sort
    for j in range(len(L-1)):
TypeError: unsupported operand type(s) for -: 'list' and 'int'

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/final review.py
bubble_sort([5,3,6,2,9,1])
[3, 5, 6, 2, 9, 1]
[3, 5, 6, 2, 9, 1]
[3, 5, 2, 6, 9, 1]
[3, 5, 2, 6, 9, 1]
[3, 5, 2, 6, 1, 9]
[3, 5, 2, 6, 1, 9]
[3, 2, 5, 6, 1, 9]
[3, 2, 5, 6, 1, 9]
[3, 2, 5, 1, 6, 9]
[3, 2, 5, 1, 6, 9]
[2, 3, 5, 1, 6, 9]
[2, 3, 5, 1, 6, 9]
[2, 3, 1, 5, 6, 9]
[2, 3, 1, 5, 6, 9]
[2, 3, 1, 5, 6, 9]
[2, 3, 1, 5, 6, 9]
[2, 1, 3, 5, 6, 9]
[2, 1, 3, 5, 6, 9]
[2, 1, 3, 5, 6, 9]
[2, 1, 3, 5, 6, 9]
[1, 2, 3, 5, 6, 9]
[1, 2, 3, 5, 6, 9]
[1, 2, 3, 5, 6, 9]
[1, 2, 3, 5, 6, 9]
[1, 2, 3, 5, 6, 9]
[1, 2, 3, 5, 6, 9]
[1, 2, 3, 5, 6, 9]
[1, 2, 3, 5, 6, 9]
[1, 2, 3, 5, 6, 9]
[1, 2, 3, 5, 6, 9]

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/final review.py
bubble_sort([5,3,6,2,9,1])
[3, 5, 6, 2, 9, 1] 0 0
[3, 5, 6, 2, 9, 1] 0 1
[3, 5, 2, 6, 9, 1] 0 2
[3, 5, 2, 6, 9, 1] 0 3
[3, 5, 2, 6, 1, 9] 0 4
[3, 5, 2, 6, 1, 9] 1 0
[3, 2, 5, 6, 1, 9] 1 1
[3, 2, 5, 6, 1, 9] 1 2
[3, 2, 5, 1, 6, 9] 1 3
[3, 2, 5, 1, 6, 9] 1 4
[2, 3, 5, 1, 6, 9] 2 0
[2, 3, 5, 1, 6, 9] 2 1
[2, 3, 1, 5, 6, 9] 2 2
[2, 3, 1, 5, 6, 9] 2 3
[2, 3, 1, 5, 6, 9] 2 4
[2, 3, 1, 5, 6, 9] 3 0
[2, 1, 3, 5, 6, 9] 3 1
[2, 1, 3, 5, 6, 9] 3 2
[2, 1, 3, 5, 6, 9] 3 3
[2, 1, 3, 5, 6, 9] 3 4
[1, 2, 3, 5, 6, 9] 4 0
[1, 2, 3, 5, 6, 9] 4 1
[1, 2, 3, 5, 6, 9] 4 2
[1, 2, 3, 5, 6, 9] 4 3
[1, 2, 3, 5, 6, 9] 4 4
[1, 2, 3, 5, 6, 9] 5 0
[1, 2, 3, 5, 6, 9] 5 1
[1, 2, 3, 5, 6, 9] 5 2
[1, 2, 3, 5, 6, 9] 5 3
[1, 2, 3, 5, 6, 9] 5 4
