from cs50 import SQL

# Connect to the SQLite database
db = SQL("sqlite:///dont-panic.db")

# Ask the user for a new password
password = input("Enter a password: ")

# Update the admin password
db.execute(
    """
    UPDATE users
    SET password = ?
    WHERE username = 'admin';
    """,
    password
)