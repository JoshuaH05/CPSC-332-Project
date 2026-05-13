<!DOCTYPE html>
<html>
<head>
    <title>Student Courses</title>
</head>
<body>
    <h1>Student Course History</h1>

    <?php
    include "db_connect.php";

    $cwid = $_GET["cwid"];

    $sql = "
        SELECT 
            st.cwid,
            st.first_name,
            st.last_name,
            c.course_no,
            c.course_title,
            e.section_no,
            e.grade
        FROM Student st
        JOIN Enrollment e 
            ON st.cwid = e.cwid
        JOIN Course c 
            ON e.course_no = c.course_no
        WHERE st.cwid = $cwid
    ";

    $result = $conn->query($sql);

    if ($result->num_rows > 0) {
        echo "<table border='1' cellpadding='5'>";
        echo "<tr>
                <th>CWID</th>
                <th>First Name</th>
                <th>Last Name</th>
                <th>Course Number</th>
                <th>Course Title</th>
                <th>Section Number</th>
                <th>Grade</th>
              </tr>";

        while ($row = $result->fetch_assoc()) {
            echo "<tr>";
            echo "<td>" . $row["cwid"] . "</td>";
            echo "<td>" . $row["first_name"] . "</td>";
            echo "<td>" . $row["last_name"] . "</td>";
            echo "<td>" . $row["course_no"] . "</td>";
            echo "<td>" . $row["course_title"] . "</td>";
            echo "<td>" . $row["section_no"] . "</td>";
            echo "<td>" . $row["grade"] . "</td>";
            echo "</tr>";
        }

        echo "</table>";
    } else {
        echo "<p>No course records found for that student.</p>";
    }

    $conn->close();
    ?>

    <p><a href="index.html">Back to homepage</a></p>
</body>
</html>