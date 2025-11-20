PHP Query Executor

A lightweight PHP-based SQL Query Executor that allows users to input and execute SELECT queries directly from a browser. This tool runs on XAMPP using PHP and MySQL and provides a simple UI to fetch and display data from your local database.

🚀 Project Overview

This project is a web-based SQL query execution tool built with PHP, MySQLi, and XAMPP.
When you run index.php on localhost, it opens a webpage containing a query input box where users can type SQL SELECT statements. The system validates the query, executes it, and displays the result in a tabular format.

The tool also dynamically fetches and displays column names from the MySQL table using the INFORMATION_SCHEMA.COLUMNS table.

This project is useful for:

Beginners learning SQL

Testing SQL queries without using phpMyAdmin

Quickly checking database tables

Building lightweight database management tools

🛠 Features
✔ Execute SQL SELECT Queries

Users can run any valid SELECT query against the connected MySQL database.

✔ Column Detection

Automatically fetches column names from the queried table.

✔ Error Handling

Displays user-friendly error messages for:

Invalid SQL syntax

Non-SELECT queries

Missing table names

Database connection issues

✔ Simple UI

A clean, textarea-based interface for writing queries.

✔ Secure Query Validation

Only allows SELECT queries to prevent unwanted database changes.

🏗 How It Works

User enters an SQL query (must start with SELECT).

PHP validates the query.

If valid, the script runs the query using mysqli_query().

It identifies the table name from the query and fetches its column names.

Results are displayed in a responsive HTML table.

📁 Project Structure
/your-project-folder
│── index.php        # Main query executor interface
│── style.css        # Optional styling
│── README.md        # Documentation

⚙️ Requirements

XAMPP (or any local PHP + MySQL server)

PHP 7+

MySQL Database

Browser (Chrome, Firefox, Edge)

🔧 Setup Instructions
1️⃣ Install XAMPP

Download and install from:
https://www.apachefriends.org/

2️⃣ Place Project in XAMPP Directory

Move your project folder inside:

htdocs/

3️⃣ Start Apache & MySQL

Start services from XAMPP Control Panel.

4️⃣ Create a Database

Open phpMyAdmin and create a database named:

webpage


Add tables and data as needed.

5️⃣ Run the Project

Visit:

http://localhost/your-project-folder/


The SQL Query Executor page will load.

📝 Example Query
SELECT * FROM users;

📸 Screenshot (Optional)

Add a screenshot here after deployment.

🧩 Code Explanation (High-Level)
🔹 Database Connection
$link = mysqli_connect($servername, $dbuser, $dbpassword, $dbname);

🔹 Query Execution
if (strpos(strtolower($search_query), 'select') === 0) {
    $result = mysqli_query($link, $search_query);
}

🔹 Fetching Column Names
SELECT COLUMN_NAME FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'your_table' AND TABLE_SCHEMA = 'webpage';

🔹 Displaying Results

Loops through fetched rows and prints them in an HTML table.

🛡 Security Note

This tool deliberately restricts SQL execution to SELECT queries only.
Using UPDATE, INSERT, DELETE, DROP, or ALTER queries is blocked for safety.

📄 License

This project is free to use for learning and personal use.

If you want, I can also:

✅ Add badges (PHP version, XAMPP, etc.)
✅ Format this README with richer visuals
✅ Create a deployment link section for live hosting
