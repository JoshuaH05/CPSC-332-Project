<!DOCTYPE html>
<html>
<head>
    <title>Course Sections</title>
</head>
<body>
    <h1>Course Sections</h1>

    <?php
    include "db_connect.php";

    $course_no = $_GET["course_no"];

    $sql = "
        SELECT 
            s.course_no,
            s.section_no,
            s.classroom,
            s.meeting_days,
            s.begin_time,
            s.end_time,
            COUNT(e.cwid) AS students_enrolled
        FROM Section s
        LEFT JOIN Enrollment e
            ON s.course_no = e.course_no
           AND s.section_no = e.section_no
        WHERE s.course_no = '$course_no'
        GROUP BY 
            s.course_no,
            s.section_no,
            s.classroom,
            s.meeting_days,
            s.begin_time,
            s.end_time
    ";

    $result = $conn->query($sql);

    if ($result->num_rows > 0) {
        echo "<table border='1' cellpadding='5'>";
        echo "<tr>
                <th>Course Number</th>
                <th>Section Number</th>
                <th>Classroom</th>
                <th>Meeting Days</th>
                <th>Begin Time</th>
                <th>End Time</th>
                <th>Students Enrolled</th>
              </tr>";

        while ($row = $result->fetch_assoc()) {
            echo "<tr>";
            echo "<td>" . $row["course_no"] . "</td>";
            echo "<td>" . $row["section_no"] . "</td>";
            echo "<td>" . $row["classroom"] . "</td>";
            echo "<td>" . $row["meeting_days"] . "</td>";
            echo "<td>" . $row["begin_time"] . "</td>";
            echo "<td>" . $row["end_time"] . "</td>";
            echo "<td>" . $row["students_enrolled"] . "</td>";
            echo "</tr>";
        }

        echo "</table>";
    } else {
        echo "<p>No sections found for that course.</p>";
    }

    $conn->close();
    ?>

    <p><a href="index.html">Back to homepage</a></p>
</body>
</html>