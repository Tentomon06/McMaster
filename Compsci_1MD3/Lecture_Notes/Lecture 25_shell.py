Python 3.11.5 (v3.11.5:cce6ba91b3, Aug 24 2023, 10:50:31) [Clang 13.0.0 (clang-1300.0.29.30)] on darwin
Type "help", "copyright", "credits" or "license()" for more information.
d = {'Vincent': ['Mark', 'Alice', 'Muneeb', 'Caleb'],
        'Alice': ['Emma', 'Caleb', 'Vincent', 'Mitchel'], 'Emma' : ["Mitchel", "Dave"]}
d
{'Vincent': ['Mark', 'Alice', 'Muneeb', 'Caleb'], 'Alice': ['Emma', 'Caleb', 'Vincent', 'Mitchel'], 'Emma': ['Mitchel', 'Dave']}
friends_of_friends(d, "Vincent")
Traceback (most recent call last):
  File "<pyshell#2>", line 1, in <module>
    friends_of_friends(d, "Vincent")
NameError: name 'friends_of_friends' is not defined

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 24/to post/Lecture 24_solutions.py
d = {'Vincent': ['Mark', 'Alice', 'Muneeb', 'Caleb'], 'Alice': ['Emma', 'Caleb', 'Vincent', 'Mitchel'], 'Emma': ['Mitchel', 'Dave']}
friends_of_friends(d, "Vincent")
['Emma', 'Vincent', 'Mitchel']
friends_of_friends(d, "Alice")
['Dave', 'Mark', 'Alice', 'Muneeb']

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 24/to post/Lecture 24_solutions.py
d = {'Vincent': ['Mark', 'Alice', 'Muneeb', 'Caleb'], 'Alice': ['Emma', 'Caleb', 'Vincent', 'Mitchel'], 'Emma': ['Mitchel', 'Dave']}
friends_of_friends(d, "Vincent")
['Emma', 'Mitchel']
friends_of_friends(d, "Alice")
['Dave', 'Mark', 'Muneeb']

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 19, in __main__.insert_after
Failed example:
    insert_after(L,2,4)
Exception raised:
    Traceback (most recent call last):
      File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1351, in __run
        exec(compile(example.source, filename, "single",
      File "<doctest __main__.insert_after[1]>", line 1, in <module>
        insert_after(L,2,4)
      File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 26, in insert_after
        L.insert(i+1, value2)
                 ^
    NameError: name 'i' is not defined
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 20, in __main__.insert_after
Failed example:
    L
Expected:
    [1, 2, 4, 3]
Got:
    [1, 2, 3]
**********************************************************************
1 items had failures:
   2 of   3 in __main__.insert_after
***Test Failed*** 2 failures.

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
Traceback (most recent call last):
  File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 44, in <module>
    doctest.testmod()
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1970, in testmod
    for test in finder.find(m, name, globs=globs, extraglobs=extraglobs):
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 940, in find
    self._find(tests, obj, name, module, source_lines, globs, {})
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1014, in _find
    self._find(tests, val, valname, module, source_lines,
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1002, in _find
    test = self._get_test(obj, name, module, globs, source_lines)
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1084, in _get_test
    return self._parser.get_doctest(docstring, globs, name,
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 676, in get_doctest
    return DocTest(self.get_examples(string, name), globs,
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 690, in get_examples
    return [x for x in self.parse(string, name)
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 652, in parse
    self._parse_example(m, name, lineno)
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 710, in _parse_example
    self._check_prompt_blank(source_lines, indent, name, lineno)
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 794, in _check_prompt_blank
    raise ValueError('line %r of the docstring for %s '
ValueError: line 2 of the docstring for __main__.absolute lacks blank after >>>: '>>>absolute(10)'

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 29, in __main__.insert_after
Failed example:
    insert_after(L,2,4)
Exception raised:
    Traceback (most recent call last):
      File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1351, in __run
        exec(compile(example.source, filename, "single",
      File "<doctest __main__.insert_after[1]>", line 1, in <module>
        insert_after(L,2,4)
      File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 36, in insert_after
        L.insert(i+1, value2)
                 ^
    NameError: name 'i' is not defined
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 30, in __main__.insert_after
Failed example:
    L
Expected:
    [1, 2, 4, 3]
Got:
    [1, 2, 3]
**********************************************************************
1 items had failures:
   2 of   3 in __main__.insert_after
***Test Failed*** 2 failures.

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
absolute(10)
                     
10
absolute(-12)
                     
12
absolute(0)
                     
0
absolute(1)
                     
-1
absoulte(-1)
                     
Traceback (most recent call last):
  File "<pyshell#13>", line 1, in <module>
    absoulte(-1)
NameError: name 'absoulte' is not defined. Did you mean: 'absolute'?
absolute(-1)
                     
1

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
absolute(1)
                     
1

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 11, in __main__.absolute
Failed example:
    absolute(1)
Expected:
    1
Got:
    -1
**********************************************************************
1 items had failures:
   1 of   5 in __main__.absolute
***Test Failed*** 1 failures.

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 15, in __main__.absolute
Failed example:
    absolute(5)
Expected:
    6
Got:
    5
**********************************************************************
1 items had failures:
   1 of   6 in __main__.absolute
***Test Failed*** 1 failures.

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 15, in __main__.absolute
Failed example:
    absolute(5)
Expected:
    6
Got:
    5
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 32, in __main__.insert_after
Failed example:
    insert_after(L,2,4)
Exception raised:
    Traceback (most recent call last):
      File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1351, in __run
        exec(compile(example.source, filename, "single",
      File "<doctest __main__.insert_after[1]>", line 1, in <module>
        insert_after(L,2,4)
      File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 38, in insert_after
        L.insert(i+1, value2)
                 ^
    NameError: name 'i' is not defined
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 33, in __main__.insert_after
Failed example:
    L
Expected:
    [1, 2, 4, 3]
Got:
    [1, 2, 3]
**********************************************************************
2 items had failures:
   1 of   6 in __main__.absolute
   2 of   3 in __main__.insert_after
***Test Failed*** 3 failures.

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 15, in __main__.absolute
Failed example:
    absolute(5)
Expected:
    6
Got:
    5
**********************************************************************
1 items had failures:
   1 of   6 in __main__.absolute
***Test Failed*** 1 failures.

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 37, in __main__.insert_after
Failed example:
    L
Expected:
    [3,10,3,10,3,10]
Got:
    [3, 10, 3, 3]
**********************************************************************
1 items had failures:
   1 of   6 in __main__.insert_after
***Test Failed*** 1 failures.

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 38, in __main__.insert_after
Failed example:
    L
Expected:
    [3,10,3,10,3,10]
Got:
    [3, 10, 3, 3]
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 42, in __main__.insert_after
Failed example:
    insert_after(L,3,10)
Exception raised:
    Traceback (most recent call last):
      File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1351, in __run
        exec(compile(example.source, filename, "single",
      File "<doctest __main__.insert_after[7]>", line 1, in <module>
        insert_after(L,3,10)
      File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 48, in insert_after
        L.insert(L.index(value1)+1, value2)
                 ^^^^^^^^^^^^^^^
    ValueError: 3 is not in list
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 43, in __main__.insert_after
Failed example:
    L
Expected:
    [1,2,4]
Got:
    [1, 2, 4]
**********************************************************************
1 items had failures:
   3 of   9 in __main__.insert_after
***Test Failed*** 3 failures.

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 38, in __main__.insert_after
Failed example:
    L
Expected:
    [3,10,3,10,3,10]
Got:
    [3, 10, 3, 3]
**********************************************************************
File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 43, in __main__.insert_after
Failed example:
    L
Expected:
    [1,2,4]
Got:
    [1, 2, 4]
**********************************************************************
1 items had failures:
   2 of   9 in __main__.insert_after
***Test Failed*** 2 failures.

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
Traceback (most recent call last):
  File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 57, in <module>
    doctest.testmod()
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1971, in testmod
    runner.run(test)
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1498, in run
    return self.__run(test, compileflags, out)
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1351, in __run
    exec(compile(example.source, filename, "single",
  File "<doctest __main__.insert_after[1]>", line 1, in <module>
  File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 48, in insert_after
    while i<len(L):
KeyboardInterrupt

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
Traceback (most recent call last):
  File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 62, in <module>
    doctest.testmod()
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1971, in testmod
    runner.run(test)
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1498, in run
    return self.__run(test, compileflags, out)
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1351, in __run
    exec(compile(example.source, filename, "single",
  File "<doctest __main__.insert_after[10]>", line 1, in <module>
  File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 53, in insert_after
    while i<len(L):
KeyboardInterrupt

= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
>>> 
= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
Traceback (most recent call last):
  File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 63, in <module>
    doctest.testmod()
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1971, in testmod
    runner.run(test)
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1498, in run
    return self.__run(test, compileflags, out)
  File "/Library/Frameworks/Python.framework/Versions/3.11/lib/python3.11/doctest.py", line 1351, in __run
    exec(compile(example.source, filename, "single",
  File "<doctest __main__.insert_after[10]>", line 1, in <module>
  File "/Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py", line 53, in insert_after
    while i<len(L):
KeyboardInterrupt
>>> 
= RESTART: /Users/denise/Library/CloudStorage/GoogleDrive-denise.geiskkovitch@gmail.com/My Drive/McMaster/Teaching/1MD3 - Intro to Programming/Winter 2025/Lectures/Week 10/Lecture 25/Lecture 25.py
