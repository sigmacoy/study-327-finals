# CSIT327 Finals Study Materials

This repository contains study files and lab work for CSIT327 Information Management 2.

## Contents

- `grade_tracker.py`: Python CLI program for student grade tracking and class statistics.
- `Python_Grade_Tracker_Lab_Instructions.pdf`: Lab instructions for the Python grade tracker.
- `Review-Final-Exams/Quiz.sql`: Solved SQL quiz with `employees` table setup, subqueries, and CTEs.
- `Review-Final-Exams/Review1.sql`: Six SQL practice prompts for subqueries, CTEs, and window functions.
- `Review-Final-Exams/Review2.sql`: Six SQL practice prompts for subqueries, CTEs, and window functions.
- `Review-Final-Exams/Review3.sql`: Five SQL practice prompts for window functions.

## Requirements

- Python 3
- A SQL database engine that supports CTEs and window functions (such as PostgreSQL, MySQL 8+, or SQLite 3.25+)

## Usage

### Run the Python Grade Tracker

1. Open a terminal in the repository root directory.
2. Run the script:

```bash
python3 grade_tracker.py
```

3. Enter the number of students, each student name, and three scores from 0 to 100.
4. Review the printed class report, class statistics, and top three students.

### Run the SQL Review Files

1. Open any `.sql` file in `Review-Final-Exams/`.
2. Execute the `CREATE TABLE` and `INSERT` statements to load the `employees` table.
3. Run the queries in `Quiz.sql` or write solutions for the prompts in `Review1.sql`, `Review2.sql`, and `Review3.sql`.
