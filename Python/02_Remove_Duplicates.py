"""
Python Proficiency - Problem 2
Remove all duplicates from a string and print the unique string.
Uses a loop as required.
"""


def remove_duplicates(text):
    """
    Removes all duplicate characters from a string, keeping only
    the first occurrence of each character. Uses a for loop.

    Logic:
      - Maintain a 'seen' set to track characters already encountered.
      - Iterate through each character in the string using a for loop.
      - If the character has NOT been seen before, add it to the result
        and mark it as seen.
      - If it HAS been seen, skip it.
      - This preserves the original order of first appearances.
    """
    seen = set()       # set for O(1) lookup of already-seen characters
    result = ""        # build the unique string character by character

    for char in text:                  # loop through each character
        if char not in seen:           # check if we've seen this character before
            result = result + char     # if not, add it to the result
            seen.add(char)             # and mark it as seen

    return result


# ── User Input ──────────────────────────────────────────────────────────────────
if __name__ == "__main__":
    print("Remove Duplicates from String")
    print("-" * 40)
    user_input = input("Enter a string to remove duplicates: ")
    print(f'Unique string: "{remove_duplicates(user_input)}"')
