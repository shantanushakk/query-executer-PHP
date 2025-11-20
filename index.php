<?php
// Enable error reporting for debugging
error_reporting(E_ALL);
ini_set('display_errors', '1');

// Connect to the database
function connectToDB($servername, $dbname, $dbuser, $dbpassword)
{
    $link = mysqli_connect($servername, $dbuser, $dbpassword, $dbname);
    if (!$link) {
        die("Connection failed: " . mysqli_connect_error());
    }
    return $link;
}

// Replace with your own database details
$servername = "localhost";
$dbname = "webpage";  // Replace with your database name
$dbuser = "root";     // Default MySQL username
$dbpassword = "";     // Default MySQL password (empty by default in XAMPP)

$link = connectToDB($servername, $dbname, $dbuser, $dbpassword);

// Search query handling
$search_query = "";
$result = null; // Initialize result variable
$error_message = ""; // Variable to store error messages
if (isset($_POST['query'])) {
    $search_query = trim($_POST['query']); // Trim whitespace
}

// Initialize result variable
if (!empty($search_query)) {
    // Check if the user has input a valid SQL query
    if (strpos(strtolower($search_query), 'select') === 0) {
        // If it's a valid SELECT query, execute it
        try {
            $result = mysqli_query($link, $search_query);
            if (!$result) {
                throw new mysqli_sql_exception(mysqli_error($link));
            }
        } catch (mysqli_sql_exception $e) {
            // Extract the main error message
            $error_message = "An error occurred: " . $e->getMessage();
        }
    } else {
        // If it's not a SELECT query, show an error
        $error_message = "Please enter a valid SELECT query.";
    }
}

if (!empty($search_query)) {
    global $tabl;
    $tabl = explode(" ", $search_query);

    if (isset($tabl[3])) {
        $colresult = "SELECT COLUMN_NAME
        FROM INFORMATION_SCHEMA.COLUMNS
        WHERE TABLE_NAME = '" . $tabl[3] . "' AND TABLE_SCHEMA = 'webpage';";

        try {
            $colresultstring = mysqli_query($link, $colresult);
            if (!$colresultstring) {
                throw new mysqli_sql_exception(mysqli_error($link));
            }
        } catch (mysqli_sql_exception $e) {
            $error_message = "An error occurred: " . $e->getMessage();
        }
    } else {
        $error_message = "Invalid query format. Please include a table name.";
    }
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Guest Book</title>
    <link rel="stylesheet" href="style.css"> 
</head>

<body>
    <!-- Search Form -->
    <form method="POST">
        <textarea id="query" name="query" rows="10" cols="80"><?php echo htmlspecialchars($search_query); ?></textarea>
        <input type="submit" value="Execute Query">
    </form>

    <!-- Display error message if there is any -->
    <?php if ($error_message): ?>
        <p style="color: red;"><?php echo $error_message; ?></p>
    <?php endif; ?>

    <!-- Display the table with search results -->
    <table>
        <thead>
            <tr>
                <?php
                if (isset($colresultstring) && mysqli_num_rows($colresultstring) > 0) {
                    while ($nt = mysqli_fetch_assoc($colresultstring)) {
                        echo "<th>{$nt['COLUMN_NAME']}</th>";
                    }
                }
                ?>
            </tr>
        </thead>
        <tbody>
            <?php
            if ($result && mysqli_num_rows($result) > 0) {
                while ($nt = mysqli_fetch_assoc($result)) {
                    echo "<tr>";
                    foreach ($nt as $column_name => $value) {
                        echo "<td>" . $value . "</td>";
                    }
                    echo "</tr>";
                }
            } else {
                echo "<tr><td colspan='5'>No results found.</td></tr>";
            }
            ?>
        </tbody>
    </table>

</body>

</html>

<?php
// Free result and close connection
if (isset($result) && $result) {
    mysqli_free_result($result);
}
if (isset($colresultstring) && $colresultstring) {
    mysqli_free_result($colresultstring);
}
mysqli_close($link);
?>