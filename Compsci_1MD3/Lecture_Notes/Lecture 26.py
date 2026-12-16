from typing import List, Dict, TextIO

import random


def associate_pair(d: Dict[str, List[str]], key: str, value: str):
    '''Add the key-value pair to d. keys may need to be associated with
    multiple values, so values are placed in a list.
    Assumption: key is immutable
    '''

    if key in d:
        d[key].append(value)
    else:
        d[key] = [value]
        


def make_dictionary(f: TextIO) -> Dict[str, List[str]]:
    '''Return a dictionary where the keys are words in f and the value
    for a key is the list of words that were found to follow the key in f.
    '''
 
    d = {}
    context = ""

    for line in f:
        word_list = line.split()

        for word in word_list:
            # We have a word and its context.
            associate_pair(d, context, word)
            # The current word becomes the context for the next word.
            context = word

    return d

def mimic_text(word_dict: Dict[str, List[str]], num_words: int) -> str:
    '''Based on the word patterns in word_dict, return a string that mimics
    that text, and has num_words words.
    '''

    story = ""
    context = ""
    
    for i in range(num_words):
        # Choose the next word, based on context
        follow_words = word_dict[context]
        word = follow_words[random.randint(0, len(follow_words) - 1)]

        story = story + ' ' + word # add to story
        context = word

    return story






