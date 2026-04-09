"""
Python Proficiency - Problem 1
Convert minutes into human-readable form.

Example:
  130 -> "2 hrs 10 minutes"
  110 -> "1 hr 50 minutes"
"""


def convert_minutes(total_minutes):
    """
    Converts a given number of minutes into a human-readable string
    of hours and minutes.

    Logic:
      - Use integer division (//) to get the number of full hours.
      - Use modulo (%) to get the remaining minutes.
      - Build the output string, handling singular/plural forms
        and edge cases (0 hours, 0 minutes).
    """
    if total_minutes < 0:
        return "Invalid input"

    hours = total_minutes // 60      # integer division: how many full hours
    minutes = total_minutes % 60     # remainder: leftover minutes

    parts = []

    if hours > 0:
        # Use "hr" for singular, "hrs" for plural
        parts.append(f"{hours} hr" if hours == 1 else f"{hours} hrs")

    if minutes > 0:
        # Use "minute" for singular, "minutes" for plural
        parts.append(f"{minutes} minute" if minutes == 1 else f"{minutes} minutes")

    # If both hours and minutes are 0
    if not parts:
        return "0 minutes"

    return " ".join(parts)


# ── User Input ──────────────────────────────────────────────────────────────────
if __name__ == "__main__":
    print("Minutes to Human-Readable Form")
    print("-" * 40)
    try:
        user_input = input("Enter number of minutes to convert: ")
        val = int(user_input)
        print(f"Result: {convert_minutes(val)}")
    except ValueError:
        print("Invalid input. Please enter a valid integer.")
