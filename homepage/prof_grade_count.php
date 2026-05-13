<!DOCTYPE html>
<html>
<head>
    <title>Grade Count</title>
</head>
<body>
    <h1>Grade Count by Course Section</h1>

    <?php
    include "db_connect.php";

    $course_no = $_GET["course_no"];
    $section_no = $_GET["section_no"];

    $sql = "
        SELECT 
            grade,
            COUNT(*) AS number_of_students
        FROM Enrollment
        WHERE course_no = '$course_no'
          AND section_no = $section_no
        GROUP BY grade
    ";

    $result = $conn->query($sql);

    if ($result->num_rows > 0) {
        echo "<table border='1' cellpadding='5'>";
        echo "<tr>
                <th>Grade</th>
                <th>Number of Students</th>
              </tr>";

        while ($row = $result->fetch_assoc()) {
            echo "<tr>";
            echo "<td>" . $row["grade"] . "</td>";
            echo "<td>" . $row["number_of_students"] . "</td>";
            echo "</tr>";
        }

        echo "</table>";
    } else {
        echo "<p>No grade records found for that course section.</p>";
    }

    $conn->close();
    ?>

    <p><a href="index.html">Back to homepage</a></p>
</body>
</html>