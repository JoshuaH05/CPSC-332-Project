<!DOCTYPE html>
<html>
<head>
    <title>Professor Classes</title>
</head>
<body>
    <h1>Professor Class Schedule</h1>

    <?php
    include "db_connect.php";

    $ssn = $_GET["ssn"];

    $sql = "
        SELECT 
            c.course_title,
            s.classroom,
            s.meeting_days,
            s.begin_time,
            s.end_time
        FROM Professor p
        JOIN Section s 
            ON p.ssn = s.professor_ssn
        JOIN Course c 
            ON s.course_no = c.course_no
        WHERE p.ssn = '$ssn'
    ";

    $result = $conn->query($sql);

    if ($result->num_rows > 0) {
        echo "<table border='1' cellpadding='5'>";
        echo "<tr>
                <th>Course Title</th>
                <th>Classroom</th>
                <th>Meeting Days</th>
                <th>Begin Time</th>
                <th>End Time</th>
              </tr>";

        while ($row = $result->fetch_assoc()) {
            echo "<tr>";
            echo "<td>" . $row["course_title"] . "</td>";
            echo "<td>" . $row["classroom"] . "</td>";
            echo "<td>" . $row["meeting_days"] . "</td>";
            echo "<td>" . $row["begin_time"] . "</td>";
            echo "<td>" . $row["end_time"] . "</td>";
            echo "</tr>";
        }

        echo "</table>";
    } else {
        echo "<p>No classes found for that professor.</p>";
    }

    $conn->close();
    ?>

    <p><a href="index.html">Back to homepage</a></p>
</body>
</html>