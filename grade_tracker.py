"""Student Grade Tracker - Python Quick-Start Lab
Name: Mc Cauley B. Bacalla
Teacher: Reymund Ortilla
Program and Course: BSCS 3 - CSIT327 Information Management 2
Date: 11 - 24 - 2026
"""

def get_valid_score(prompt):
    """Keep asking until the user enters a number from 0 to 100.

    Args:
        prompt (str): The prompt to display to the user.
    Returns:
        float: A valid score between 0 and 100 inclusive.
    """

    while True:
        try:
            score = float(input(prompt))
            if 0 <= score <= 100:
                return score
            print("Invalid. Score must be between 0 and 100.")
        except ValueError:
            print("Invalid input. Please enter a number.")


def calculate_average(scores):
    """Return the average of a list of numbers.

    Args:
        scores (list): A list of numeric scores.
    Returns:
        float: The arithmetic mean of the scores.
    """
    return sum(scores) / len(scores) if scores else 0.0


def get_grade(avg):
    """Return a letter grade (A/B/C/D/F) for an average.

    Args:
        avg (float): The numeric average.
    Returns:
        str: Letter grade (A, B, C, D, F, or 'Invalid average').
    """
    if avg < 0 or avg > 100:
        return "Invalid average"
    if avg >= 80:
        return "A"
    elif avg >= 70:
        return "B"
    elif avg >= 60:
        return "C"
    elif avg >= 50:
        return "D"
    else:
        return "F"


def get_stats(avg_list):
    """Return (highest, lowest, mean) for a list of averages.

    Args:
        avg_list (list): A list of numeric averages.
    Returns:
        tuple: (highest, lowest, class_mean) as floats.
    """
    if not avg_list:
        return (0.0, 0.0, 0.0)
    highest = max(avg_list)
    lowest = min(avg_list)
    mean = sum(avg_list) / len(avg_list)
    return (highest, lowest, mean)


def print_report(records):
    """Print the formatted table. records = list of (name, avg, grade).

    Args:
        records (list): List of tuples (name, average, grade).
    """
    print("===== CLASS REPORT =====")
    print(f"{'Name':<12}{'Average':>8}{'Grade':>6}")
    for name, avg, grade in records:
        print(f"{name:<12}{avg:>8.2f}{grade:>6}")
    print("-" * 26)


def main():
    """Run the Student Grade Tracker program."""
    records = []                      # list of tuples (name, avg, grade)
    averages = []                     # list of averages for statistics

    # Get number of students with validation
    while True:
        try:
            n = int(input("How many students? "))
            if n > 0:
                break
            print("Please enter a positive number.")
        except ValueError:
            print("Invalid input. Please enter a whole number.")

    for i in range(n):
        name = input(f"Student {i + 1} name: ")
        scores = []
        for j in range(3):
            scores.append(get_valid_score(f"  Score {j + 1}: "))

        avg = calculate_average(scores)
        grade = get_grade(avg)
        records.append((name, avg, grade))
        averages.append(avg)

    print_report(records)

    # Class statistics
    highest, lowest, class_mean = get_stats(averages)
    print(f"Highest: {highest:.2f}   Lowest: {lowest:.2f}   Class mean: {class_mean:.2f}")

    # Top 3 students
    sorted_records = sorted(records, key=lambda r: r[1], reverse=True)
    top3_names = [r[0] for r in sorted_records[:3]]
    print(f"Top 3: {', '.join(top3_names)}")


if __name__ == "__main__":
    main()