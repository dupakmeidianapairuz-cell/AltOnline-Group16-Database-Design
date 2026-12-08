AltOnline AB – Database Design I
Milestone 4 – Python Application Programs
Group 16
Uppsala University
Autumn 2026

==================================================
1. PROGRAM DESCRIPTION
==================================================

This project contains two Python application programs developed to interact with the AltOnline relational database hosted on the university MySQL server.

Program 1: browse_department.py

The program accepts a department ID and determines whether the selected department is a leaf or non-leaf department.

For a non-leaf department, the program displays the IDs and titles of its immediate child departments.

For a leaf department, the program displays the product IDs, product titles, and current retail prices, including discounts and VAT.

Program 2: change_discount.py

The program accepts a product ID, displays the current product discount, and allows the user to enter a new discount.

The new discount is validated before the database is updated. The program requires user confirmation and uses transaction management to commit or roll back changes as appropriate.

==================================================
2. SYSTEM REQUIREMENTS
==================================================

- Python 3.12 (tested with Python 3.12.16)
- PyMySQL 1.2.4
- Paramiko 5.1.0
- Internet connection
- Valid university SSH credentials
- Valid MySQL credentials for Group 16
- A verified SSH host key for the university server

==================================================
3. PROJECT FILES
==================================================

browse_department.py
    Program for browsing departments and products.

change_discount.py
    Program for displaying and updating product discounts.

sshtunnel.py
    SSH tunnel management module adapted from the
    course-provided template.

template_mysql.py
    Program for testing the database connection.

requirements.txt
    Required external Python libraries.

README.txt
    Installation and execution instructions.

==================================================
4. INSTALLATION
==================================================

Open a terminal in the project directory.

Create a Python virtual environment using uv:

    uv venv --python 3.12

Install the required libraries:

    uv pip install -r requirements.txt

Alternatively, using a standard Python 3.12 installation on Windows:

    py -3.12 -m venv .venv

    .\.venv\Scripts\python.exe -m pip install -r requirements.txt

Before running the programs, ensure that the university SSH server's verified host key is available in the user's SSH known_hosts file.

==================================================
5. RUNNING THE PROGRAMS
==================================================

The following commands are intended for Windows PowerShell.

Test the database connection:

    .\.venv\Scripts\python.exe template_mysql.py

Run Program 1:

    .\.venv\Scripts\python.exe browse_department.py

Run Program 2:

    .\.venv\Scripts\python.exe change_discount.py

Each program requires the following credentials:

1. University Studium username
2. University password A
3. MySQL group password

Passwords are entered interactively and are not stored directly in the source code.

==================================================
6. EXAMPLE INPUTS
==================================================

Program 1:

Department ID 1002:
    Displays the immediate child departments of Electronics.

Department ID 1010:
    Displays products in the Laptops department.

Department ID 1024:
    Displays a message indicating that the Audio department
    contains no products.

Program 2:

Product ID 2004:
    Displays the current discount for Laptop Air 13 and allows
    the user to enter a new discount.

Valid discount values range from 0 to 100 percent, with a maximum of two decimal places.

==================================================
7. DATABASE CONNECTION
==================================================

SSH server: fries.it.uu.se
SSH port: 22
Remote MySQL host: 127.0.0.1
Remote MySQL port: 3306
Database: ht26_2_1dl301_group_16

The programs connect to the university database through an SSH tunnel.

==================================================
8. DATA INTEGRITY AND SECURITY
==================================================

The programs use parameterized SQL queries to handle user-provided values.

Product discounts are validated before updates are performed. Updates are committed only after user confirmation, and uncommitted changes are rolled back when an update fails.

The SSH connection uses host-key verification and a timeout to prevent indefinite waiting when the connection fails.

During application testing, modified product discounts were restored to their original values. Final database validation confirmed that the sample data checks and historical order totals remained consistent with Milestone 3.

No passwords are included in the distributed source files.