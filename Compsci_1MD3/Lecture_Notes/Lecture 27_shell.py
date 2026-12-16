Python 3.11.5 (v3.11.5:cce6ba91b3, Aug 24 2023, 10:50:31) [Clang 13.0.0 (clang-1300.0.29.30)] on darwin
Type "help", "copyright", "credits" or "license()" for more information.

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 26/to post/Lecture 26.py
file = open("alice.txt","r")
d = make_dictionary(file)
mimic_text(d, 10)
' Alice was beginning very angrily, but the Hatter and the'
mimic_text(d,50)
" Alice was beginning very angrily, but the Hatter was out of sight: then it chuckled. `What fun!' said the Gryphon, sighing in his turn; and both creatures hid their faces in their paws. `And how many hours a day did you do lessons?' said Alice, in a coaxing tone, and"
t=("Alice","was","beginning")
t
('Alice', 'was', 'beginning')
t[0]
'Alice'
t[1]
'was'
file.close()
file = open("short.txt","r")
d=make_dictionary(file)
d
{('', '', ''): ['My'], ('', '', 'My'): ['cat'], ('', 'My', 'cat'): ['is'], ('My', 'cat', 'is'): ['green.', 'scared'], ('cat', 'is', 'green.'): ['My'], ('is', 'green.', 'My'): ['dog'], ('green.', 'My', 'dog'): ['is'], ('My', 'dog', 'is'): ['a', 'scared'], ('dog', 'is', 'a'): ['mutt.'], ('is', 'a', 'mutt.'): ['My'], ('a', 'mutt.', 'My'): ['cat'], ('mutt.', 'My', 'cat'): ['is'], ('cat', 'is', 'scared'): ['of'], ('is', 'scared', 'of'): ['noise.', 'the'], ('scared', 'of', 'noise.'): ['My'], ('of', 'noise.', 'My'): ['dog'], ('noise.', 'My', 'dog'): ['is'], ('dog', 'is', 'scared'): ['of'], ('scared', 'of', 'the'): ['cat.'], ('of', 'the', 'cat.'): ['Run'], ('the', 'cat.', 'Run'): ['dog'], ('cat.', 'Run', 'dog'): ['run!']}

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 26/to post/Lecture 26.py
file = open("short.txt", "r")
d = {}
append_dictionary(file, d, 3)
{('', '', ''): ['My'], ('', '', 'My'): ['cat'], ('', 'My', 'cat'): ['is'], ('My', 'cat', 'is'): ['green.', 'scared'], ('cat', 'is', 'green.'): ['My'], ('is', 'green.', 'My'): ['dog'], ('green.', 'My', 'dog'): ['is'], ('My', 'dog', 'is'): ['a', 'scared'], ('dog', 'is', 'a'): ['mutt.'], ('is', 'a', 'mutt.'): ['My'], ('a', 'mutt.', 'My'): ['cat'], ('mutt.', 'My', 'cat'): ['is'], ('cat', 'is', 'scared'): ['of'], ('is', 'scared', 'of'): ['noise.', 'the'], ('scared', 'of', 'noise.'): ['My'], ('of', 'noise.', 'My'): ['dog'], ('noise.', 'My', 'dog'): ['is'], ('dog', 'is', 'scared'): ['of'], ('scared', 'of', 'the'): ['cat.'], ('of', 'the', 'cat.'): ['Run'], ('the', 'cat.', 'Run'): ['dog'], ('cat.', 'Run', 'dog'): ['run!']}
append_dictionary(file, d, 5)
{}
file.close()
file = open("short.txt", "r")
d = {}
append_dictionary(file, d, 4)
{('', '', '', ''): ['My'], ('', '', '', 'My'): ['cat'], ('', '', 'My', 'cat'): ['is'], ('', 'My', 'cat', 'is'): ['green.'], ('My', 'cat', 'is', 'green.'): ['My'], ('cat', 'is', 'green.', 'My'): ['dog'], ('is', 'green.', 'My', 'dog'): ['is'], ('green.', 'My', 'dog', 'is'): ['a'], ('My', 'dog', 'is', 'a'): ['mutt.'], ('dog', 'is', 'a', 'mutt.'): ['My'], ('is', 'a', 'mutt.', 'My'): ['cat'], ('a', 'mutt.', 'My', 'cat'): ['is'], ('mutt.', 'My', 'cat', 'is'): ['scared'], ('My', 'cat', 'is', 'scared'): ['of'], ('cat', 'is', 'scared', 'of'): ['noise.'], ('is', 'scared', 'of', 'noise.'): ['My'], ('scared', 'of', 'noise.', 'My'): ['dog'], ('of', 'noise.', 'My', 'dog'): ['is'], ('noise.', 'My', 'dog', 'is'): ['scared'], ('My', 'dog', 'is', 'scared'): ['of'], ('dog', 'is', 'scared', 'of'): ['the'], ('is', 'scared', 'of', 'the'): ['cat.'], ('scared', 'of', 'the', 'cat.'): ['Run'], ('of', 'the', 'cat.', 'Run'): ['dog'], ('the', 'cat.', 'Run', 'dog'): ['run!']}
mimic_text(d,10)
Traceback (most recent call last):
  File "<pyshell#20>", line 1, in <module>
    mimic_text(d,10)
  File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 26/to post/Lecture 26.py", line 51, in mimic_text
    follow_words = word_dict[context]
KeyError: ('', '', '')
mimic_text(d,10)
Traceback (most recent call last):
  File "<pyshell#21>", line 1, in <module>
    mimic_text(d,10)
  File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 26/to post/Lecture 26.py", line 51, in mimic_text
    follow_words = word_dict[context]
KeyError: ('', '', '')
>>> d[("","","")]= ["","",""]
>>> mimic_text(d,10)
'          '
>>> 
= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 26/to post/Lecture 26.py
>>> file = open("short.txt","r")
>>> d={}
>>> append_dictionary(file, d, 4)
>>> d
{}
>>> file.close()
>>> 
= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 26/to post/Lecture 26.py
>>> file = open("short.txt", "r")
>>> d = {}
>>> append_dictionary(file, d, 3)
>>> 
= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 26/to post/Lecture 26.py
>>> file = open("short.txt", "r")
>>> d = {}
>>> append_dictionary(file, d, 3)
>>> d
{}
>>> L = [5,1,9,3,4]
>>> 
= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 11/Lecture 27/Lecture 27.py
>>> L = create_random_list(10,100)
>>> L
[88, 17, 45, 62, 5, 53, 81, 26, 98, 73]
>>> find_min_index(L,0)
4
