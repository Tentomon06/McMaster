import random
from typing import Dict, List, Tuple, Optional

def create_deck() -> Dict[str, List[str]]:
    """
    Returns a deck of the game of Clue.

    >>> deck = create_deck()
    >>> deck
    {suspects: ["Miss Scarlet", "Colonel Mustard", "Mrs. White", "Mr. Green", "Mrs. Peacock", "Professor Plum"],
    weapons: ["Candlestick", "Dagger", "Lead Pipe", "Revolver", "Rope", "Wrench"],
    rooms: ["Hall", "Lounge", "Dining Room", "Kitchen", "Ballroom", "Conservatory", "Billiard Room", "Library", "Study"]}
    """
    return {
        'suspects': ["Miss Scarlet", "Colonel Mustard", "Mrs. White", "Mr. Green", "Mrs. Peacock", "Professor Plum"],
        'weapons': ["Candlestick", "Dagger", "Lead Pipe", "Revolver", "Rope", "Wrench"],
        'rooms': ["Hall", "Lounge", "Dining Room", "Kitchen", "Ballroom", "Conservatory", "Billiard Room", "Library", "Study"]
    }

def select_solution(deck: Dict[str, List[str]]) -> Dict[str, str]:
    """
    Receives the playing deck and returns a dictionary of a randomly selected solution
    containing one suspect, one weapon, and one room. Returns the selected solution to the game.

    >>> solution = select_solution(deck)
    >>> solution
    {'Miss Scarlet', 'rope', 'library'}    
    """   
    return {
        'suspect': random.choice(deck['suspects']),
        'weapon': random.choice(deck['weapons']),
        'room': random.choice(deck['rooms'])
    }
   
def deal_cards(deck: Dict[str, List[str]], solution: Dict[str, str]) -> Tuple[List[str], List[str]]:
    """
    Receives the dictionary of deck of cards and the dictionary of the solutions and deals
    the remaining cards to the player and computer. Function returns two tuples, the player
    computer hands.

    >>> player_hand, computer_hand = deal_cards(deck, solution)
    >>> player_hand
    ['Colonel Mustard', 'Conservatory', 'Library', 'Study', 'Candlestick', 'Billiard Room', 'Miss Scarlet', 'Mrs. Peacock', 'Professor Plum']
    >>> cumputer_hand
    ['Dagger', 'Ballroom', 'Mrs. White', 'Hall', 'Lounge', 'Revolver', 'Kitchen', 'Rope', 'Lead Pipe']
    """
    # Combine all cards into one list
    all_cards = deck['suspects'] + deck['weapons'] + deck['rooms']
    
    # Remove solution cards from the deck
    remaining_cards = [card for card in all_cards if card not in solution.values()]
    
    # Shuffle the remaining cards
    random.shuffle(remaining_cards)
    
    # Deal cards: alternate cards between player and computer
    player_hand = remaining_cards[::2]
    computer_hand = remaining_cards[1::2]
    
    return player_hand, computer_hand
   

def make_accusation(suspect: str, weapon: str, room: str, solution: Dict[str, str]) -> bool:
    """
    Receives the suspect, weapon, room, and solution and returns a boolean of whether
    the accussation was correct.

    >>> solution = {'suspect': 'Miss Scarlet', 'weapon': 'Rope', 'room': 'Hall'}
    >>> make_accusation('Miss Scarlet', 'Rope', 'Hall', solution)
    True
    >>> make_accusation('Colonel Mustard', 'Rope', 'Hall', solution)
    False
    >>> make_accusation('Miss Scarlet', 'Candlestick', 'Hall', solution)
    False
    >>> make_accusation('Miss Scarlet', 'Rope', 'Library', solution)
    False
    """
    return (
        suspect == solution['suspect'] and
        weapon == solution['weapon'] and
        room == solution['room']
    )
   

def handle_suggestion(suggestion: Tuple[str, str, str], computer_hand: List[str]) -> Optional[str]:
    """
    Receives a players suggestion and the computer's hand and checks if the computer can
    disprove the player's suggestion (i.e., has any of the cards). If it can, it returns a card to
    show. If it can't, it does not return anything.

    >>> card_shown = handle_suggestion(('Miss Scarlet', 'Rope', 'Hall'), ['Colonel Mustard', 'Miss Scarlet', 'Wrench'])
    The computer shows a card: Miss Scarlet
    >>> card_shown
    'Miss Scarlet'
    >>> card_shown = handle_suggestion(('Miss Scarlet', 'Rope', 'Hall'), ['Colonel Mustard', 'Wrench', 'Hall'])
    The computer shows a card: Hall
    >>> card_shown   
    'Hall'
    >>> card_shown = handle_suggestion(('Miss Scarlet', 'Rope', 'Hall'), ['Colonel Mustard', 'Wrench', 'Kitchen'])
    >>> card_shown
    """
    for card in suggestion:
        if card in computer_hand:
            print(f"The computer shows a card: {card}")
            return card
    return None

def get_player_input(deck: Dict[str, List[str]], player_hand: List[str]) -> Tuple[str, Optional[Tuple[str, str, str]]]:
    """
    Receives the deck and the player's hand, and asks the player whether they would like to
    make a suggestion(S), accussation(A), or pass(P). Returns player's choice and the suggestion
    or accussation if those were selected. If the input is invalid, it calls this function again
    to get valid input.

    >>> play_input = get_player_input(deck, player_hand)
    Your hand: ['Colonel Mustard', 'Conservatory', 'Library', 'Study', 'Candlestick', 'Billiard Room', 'Miss Scarlet', 'Mrs. Peacock', 'Professor Plum']

    Options:
    Suspects: ['Miss Scarlet', 'Colonel Mustard', 'Mrs. White', 'Mr. Green', 'Mrs. Peacock', 'Professor Plum']
    Weapons: ['Candlestick', 'Dagger', 'Lead Pipe', 'Revolver', 'Rope', 'Wrench']
    Rooms: ['Hall', 'Lounge', 'Dining Room', 'Kitchen', 'Ballroom', 'Conservatory', 'Billiard Room', 'Library', 'Study']

    Suggestion (S), Accusation (A), or Pass (P)? S
    Suspect: Mrs. white
    Weapon: Revolver
    Room: Kitchen
    >>> play_input
    ("S",("Mrs. White", "Kitchen, "Revolver"))


    >>> play_input = get_player_input(deck, player_hand)
    Your hand: ['Colonel Mustard', 'Conservatory', 'Library', 'Study', 'Candlestick', 'Billiard Room', 'Miss Scarlet', 'Mrs. Peacock', 'Professor Plum']

    Options:
    Suspects: ['Miss Scarlet', 'Colonel Mustard', 'Mrs. White', 'Mr. Green', 'Mrs. Peacock', 'Professor Plum']
    Weapons: ['Candlestick', 'Dagger', 'Lead Pipe', 'Revolver', 'Rope', 'Wrench']
    Rooms: ['Hall', 'Lounge', 'Dining Room', 'Kitchen', 'Ballroom', 'Conservatory', 'Billiard Room', 'Library', 'Study']

    Suggestion (S), Accusation (A), or Pass (P)? P
    >>> play_input
    ("P")
    """
    choice = input("Suggestion (S), Accusation (A), or Pass (P)? ").strip().upper()
    if choice in {"S", "A"}:
        suspect = input("Suspect: ").strip().title()
        weapon = input("Weapon: ").strip().title()
        room = input("Room: ").strip().title()

        # Validate input
        if suspect not in deck["suspects"] or weapon not in deck["weapons"] or room not in deck["rooms"]:
            print("Invalid suspect, weapon, or room. Try again.")
            return get_player_input(deck, player_hand)  # Recursive call for valid input

        return choice, (suspect, weapon, room)

    # If the player wants to pass
    elif choice == "P":
        return "P", None

    # If the input is invalid, prompt again
    else:
        print("Invalid input. Please enter S, A, or P.")
        return get_player_input(deck, player_hand)  # Recursive call for valid input

def computer_turn(deck: Dict[str, List[str]], computer_hand: List[str], known_cards: List[str]) -> Tuple[str, Optional[Tuple[str, str, str]]]:
    """
    Receives the deck, computer's hand, and  list of known cards by the computer, and simulates the
    computer's turn by prioritizing suggestions, making an accussation only when certain, and
    passing if there are not other options. Returns the computer's "choice" and the suspect,
    weapon, and room for suggestions or accussations.

    >>> computer = computer_turn(deck, computer_hand, known_cards)
    The computer suggests Mrs. Peacock with the candlestick in the study 
    >>> computer
    ("S", ("Mrs. Peacock", "candlestick", "study"))
    """
    # Figure out possible unknown cards (cards not in hand and not known)
    suspects = [s for s in deck['suspects'] if s not in computer_hand and s not in known_cards]
    weapons = [w for w in deck['weapons'] if w not in computer_hand and w not in known_cards]
    rooms = [r for r in deck['rooms'] if r not in computer_hand and r not in known_cards]

    # If only one option left in each category, the computer can accuse
    if len(suspects) == 1 and len(weapons) == 1 and len(rooms) == 1:
        print(f"The computer accuses {suspects[0]} with the {weapons[0]} in the {rooms[0].lower()}")
        return "A", (suspects[0], weapons[0], rooms[0])

    # If there are still unknowns, make a suggestion
    if suspects and weapons and rooms:
        suspect = random.choice(suspects)
        weapon = random.choice(weapons)
        room = random.choice(rooms)
        print(f"The computer suggests {suspect} with the {weapon.lower()} in the {room.lower()}")
        return "S", (suspect, weapon, room)

    # Otherwise, pass
    return "P", None

def play_game() -> None:
    """
    Function plays the game. Creates the initial deck, solution, and player and computer hands.
    Keeps the player and computer turns going (the player always starts first). Determines when
    the player or computer have won and ends the game.
    """
    deck = create_deck()
    solution = select_solution(deck)
    player_hand, computer_hand = deal_cards(deck, solution)
    known_cards = computer_hand.copy()

    print("\nWelcome to the game of Clue!")
    game_over = False

    while not game_over:
        # Player Turn
        player_choice, player_action = get_player_input(deck, player_hand)

        if player_choice == "S":
            suspect, weapon, room = player_action
            handle_suggestion((suspect, weapon, room), computer_hand)

        elif player_choice == "A":
            suspect, weapon, room = player_action
            if make_accusation(suspect, weapon, room, solution):
                print("Congratulations! You solved the mystery and won the game!")
                game_over = True
                continue
            else:
                print("Your accusation was incorrect. The computer wins!")
                game_over = True
                continue

        # Computer Turn
        computer_choice, computer_action = computer_turn(deck, computer_hand, known_cards)

        if computer_choice == "S":
            suspect, weapon, room = computer_action
            # If player has any of the suggested cards
            for card in (suspect, weapon, room):
                if card in player_hand:
                    print(f"You show the computer a card: {card}")
                    known_cards.append(card)
                    break

        elif computer_choice == "A":
            suspect, weapon, room = computer_action
            if make_accusation(suspect, weapon, room, solution):
                print(f"The computer solved the mystery with {suspect}, {weapon}, in the {room.lower()}. It wins!")
                game_over = True
                continue
            else:
                print(f"The computer made a wrong accusation: {suspect}, {weapon}, {room}. You win!")
                game_over = True
                continue

        elif computer_choice == "P":
            print("The computer passes its turn.")
