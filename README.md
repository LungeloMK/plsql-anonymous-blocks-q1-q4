# PL/SQL Practice: Anonymous Blocks (Q1–Q4)

This repository contains PL/SQL anonymous blocks for a set of practice questions. Each script is self-contained and can be executed in SQL*Plus or SQL Developer.

## Question 1 — Book details by ISBN and VAT-inclusive price
Write a PL/SQL anonymous block that prompts the user to enter an International Standard Book Number (ISBN). The block displays the book’s title, author (last name and first name), publisher name, and edition year. Using a PL/SQL variable, calculate the selling price inclusive of VAT at 14%, and display it as shown in the sample output.

## Question 2 — Circle measurements (diameter, circumference, area)
Write a PL/SQL block to compute circle measurements. Prompt the user to enter the radius `r` and a choice of measurement to compute at runtime:
- Choice 1: Diameter = 2r
- Choice 2: Circumference = 2πr
- Choice 3: Area = πr²
- Choice 4: Exit the program
Note: π should be declared as a constant with the value 22.3 (as per the question statement).

## Question 3A — Cylinder: volume and surface area
Write a PL/SQL anonymous block to prompt the user for the radius of the base of a cylinder and the height of the cylinder. The program calculates and displays:
- Volume = π(r²) × height
- Surface Area = 2π(r²) + 2π(r × height)
Declare π as a constant with the value 22.3 and display the results with appropriate messages.

## Question 3B — Book profit/gain by ISBN
Create a PL/SQL anonymous block that accepts the book ISBN and displays detailed information:
- Title
- Category
- Publisher name and edition year
- Cost price and retail price
Compute and display the expected profit/gain from sales: Profit = Retail − Cost. Use `%TYPE` attributes where appropriate.

## Question 4 — Order summary using RECORD and %TYPE
Construct a PL/SQL block that accepts an order number and displays the order information including:
- Customer information (using a RECORD comprised of `%TYPE` fields)
- Number of distinct items in the order
- Total quantity of items
- Total retail value of the order
Use `%TYPE` attributes and aggregate results as in the sample output.

## Files
- `question1.sql` — Q1: Book details and VAT-inclusive price.
- `question2.sql` — Q2: Circle measurements by choice.
- `question3.sql` — Q3A: Cylinder volume and surface area.
- `question3_book.sql` — Q3B: Book profit/gain by ISBN.
- `question4.sql` — Q4: Order summary using RECORD.

## Running the scripts
From SQL*Plus or SQL Developer, run any script and follow the prompts, for example:
```
@question1.sql
@question2.sql
@question3.sql
@question3_book.sql
@question4.sql
```
