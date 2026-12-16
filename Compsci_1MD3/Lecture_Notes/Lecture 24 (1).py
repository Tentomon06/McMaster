from typing import Dict, List

def invert(d: Dict[int, int])-> Dict[int, List[int]]:
    """
    >>> invert({1:2, 3:4, 5:6})
    {2:[1], 4:[3], 6:[5]}
    >>> invert({1:2, 3:4, 5:2})
    {2:[1, 5], 4:[3]}
    >>> invert({})
    {}
    """
    inverted={}

    for i in d:
        if d[i] not in inverted:
            inverted[d[i]]=[i]
        else:
            inverted[d[i]].append(i)
    return inverted


def collapse(d1: Dict[str, str], d2: Dict[str, str])-> Dict[str, str]:
    """
    >>> collapse({"Alice":"Bob"}, {"Bob":"Chris"})
    {"Alice":"Chris"}
    >>> collapse({"Alice":"Bob", "Mike":"Sara", "Mark": "Dave"}, {"Bob":"Chris", "Dave":"Bob"})
    {"Alice":"Chris", "Mark":"Bob"}
    >>> collapse({"Alice":"Alex", "Mike":"Sara", "Mark": "Dave"}, {"Bob":"Chris", "Dave":"Bob"})
    {"Mark":"Bob"}
    >>> collapse({}, {})
    {}
    """
    d = {}

    for key in d1:
        if d1[key] in d2:
            d[key] = d2[d1[key]]
    return d





def friends_of_friends(d: Dict[str, List[str]], name:str)-> List[str]:
    """
    >>> d = {'Vincent': ['Mark', 'Alice', 'Muneeb', 'Caleb'],'Alice': ['Emma', 'Caleb', 'Vincent', 'Mitchel'], 'Emma' : ["Mitchel", "Dave"]}
    >>> friends_of_friends(d, "Vincent")
    ["Emma", "Mitchel"]
    >>> friends_of_friends(d, "Alice")
    ["Mark", "Muneeb", "Dave"]
    """
    to_suggest = []

    for user in d[name]:
        if user in d:
            for second_user in d[user]:
                if not second_user in d[name] and second_user != name:
                    to_suggest.append(second_user)
    return to_suggest

d = {'Vincent': ['Mark', 'Alice', 'Muneeb', 'Caleb'],'Alice': ['Emma', 'Caleb', 'Vincent', 'Mitchel'], 'Emma' : ["Mitchel", "Dave"]}


    

    
