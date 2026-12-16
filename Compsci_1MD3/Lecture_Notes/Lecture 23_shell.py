Python 3.11.5 (v3.11.5:cce6ba91b3, Aug 24 2023, 10:50:31) [Clang 13.0.0 (clang-1300.0.29.30)] on darwin
Type "help", "copyright", "credits" or "license()" for more information.

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 9/Lecture 22/to post/Lecture 22.py
get_bandnames("bands.txt")
['The Beatles', 'Charli XCX', 'Chopin', 'Micheal Jackson', 'Nickelback']
average_rating("bands.txt")
7.6
average_rating("bands.txt")
6.2

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 9/Lecture 22/to post/Lecture 22.py
create_playlist("bands.txt", "playlist.txt", 7)
Traceback (most recent call last):
  File "<pyshell#3>", line 1, in <module>
    create_playlist("bands.txt", "playlist.txt", 7)
  File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 9/Lecture 22/to post/Lecture 22.py", line 47, in create_playlist
    if line.strip().split(",")[1] >=threshold:
TypeError: '>=' not supported between instances of 'str' and 'int'

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 9/Lecture 22/to post/Lecture 22.py
create_playlist("bands.txt", "playlist.txt", 7)

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 9/Lecture 22/to post/Lecture 22.py
create_playlist("bands.txt", "playlist.txt", 7)
create_playlist("bands.txt", "playlist.txt", 7)
create_playlist("bands.txt", "playlist.txt", 9)
d = {}
type(d)
<class 'dict'>
d["Alice"] = "Bob"
d
{'Alice': 'Bob'}
d["Mark"]="Stephen"
d
{'Alice': 'Bob', 'Mark': 'Stephen'}
for key in d:
    print key
    
SyntaxError: incomplete input
for key in d:
    print(key)

    
Alice
Mark
d[1.5]="Daniel"
d
{'Alice': 'Bob', 'Mark': 'Stephen', 1.5: 'Daniel'}
d[True]=False
d
{'Alice': 'Bob', 'Mark': 'Stephen', 1.5: 'Daniel', True: False}
s = "abc"
s[1]="z"
Traceback (most recent call last):
  File "<pyshell#24>", line 1, in <module>
    s[1]="z"
TypeError: 'str' object does not support item assignment
L = [1,2,3]
L[0]=5
L
[5, 2, 3]
d
{'Alice': 'Bob', 'Mark': 'Stephen', 1.5: 'Daniel', True: False}
d={}
d
{}
d["Alice"]="Bob"
d["Alice"].append("Mark")
Traceback (most recent call last):
  File "<pyshell#32>", line 1, in <module>
    d["Alice"].append("Mark")
AttributeError: 'str' object has no attribute 'append'
d
{'Alice': 'Bob'}
d={}
d
{}
d["Alice"]=["Bob"]
d
{'Alice': ['Bob']}
d["Alice"].append("Mark")
d
{'Alice': ['Bob', 'Mark']}
d["Casey"]=[]
d
{'Alice': ['Bob', 'Mark'], 'Casey': []}
alice_friends = d["Alice"]
alice_friends[1]
'Mark'
birthdays={}
birthdays["March"]={}
birthdays
{'March': {}}
birthdays["March"][7]=["Alice"]
d
{'Alice': ['Bob', 'Mark'], 'Casey': []}
>>> birthdays
{'March': {7: ['Alice']}}
>>> birthdays["March"][7].append("Casey")
>>> birthdays
{'March': {7: ['Alice', 'Casey']}}
>>> birthdays["April"]={}
>>> birthdays["April"][1]=["Mark"]
>>> birthdays["April"][2]=["Mary"]
>>> birthdays
{'March': {7: ['Alice', 'Casey']}, 'April': {1: ['Mark'], 2: ['Mary']}}
>>> if "June" in birthdays:
...     birthdays["June"][1]=["James"]
... else:
...     birthdays["June"]={}
...     birthdays["June"][1]=["James"]
... 
...     
>>> birthdays
{'March': {7: ['Alice', 'Casey']}, 'April': {1: ['Mark'], 2: ['Mary']}, 'June': {1: ['James']}}
>>> if 1 in birthdays["April"]:
...     birthdays["April"][1].append("Morgan")
... else:
...     birthdays["April"][1]={}
...     birthdays["April"][1]=["Morgan"]
... 
...     
>>> birthdays
{'March': {7: ['Alice', 'Casey']}, 'April': {1: ['Mark', 'Morgan'], 2: ['Mary']}, 'June': {1: ['James']}}
