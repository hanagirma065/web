
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Grade Report</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f0f0f0;
            padding: 30px;
        }

        .container {
            background: white;
            max-width: 500px;
            margin: auto;
            padding: 25px;
            border-radius: 12px;
        }

        h1 {
            text-align: center;
            color: #243b64;
        }

        input {
            width: 95%;
            padding: 10px;
            margin: 8px 0;
        }

        button {
            background: #243b64;
            color: white;
            padding: 12px;
            border: none;
            cursor: pointer;
            width: 100%;
        }

        #result {
            margin-top: 20px;
        }
    </style>
</head>

<body>

<div class="container">

    <h1>Student Grade Report</h1>

    <h3>Student Information</h3>

    <label>Student Name:</label>
    <input type="text" id="ATE/4011/16"
           placeholder="HANA GIRMA">

    <h3>Enter Your Marks</h3>

    <label>Mathematics:</label>
    <input type="number" id="math" placeholder="60 - 100">

    <label>Physics:</label>
    <input type="number" id="physics" placeholder="58 - 100">

    <label>Java:</label>
    <input type="number" id="java" placeholder="73 - 100">

    <button onclick="calculateGrade()">
        Calculate Result
    </button>

    <div id="result"></div>

</div>

<script>

function calculateGrade() {

    let name = document.getElementById("studentName").value;

    let math = Number(document.getElementById("math").value);
    let physics = Number(document.getElementById("physics").value);
    let java = Number(document.getElementById("java").value);

    if (name.trim() === "" ||
        [math, physics, java].some(mark =>
        !Number.isFinite(mark) || mark < 0 || mark > 100)) {

        alert("Enter your name and valid marks from 0 to 100!");
        return;
    }

    let total = math + physics + java;
    let average = total / 3;

    let grade;

    if (average >= 90) {
        grade = "Excellent";
    } else if (average >= 75) {
        grade = "Very Good";
    } else if (average >= 60) {
        grade = "Good";
    } else if (average >= 50) {
        grade = "Pass";
    } else {
        grade = "Fail";
    }

    document.getElementById("result").innerHTML =
        "<h2>Student Result</h2>" +
        "<p>Student Name: " HANA GIRMA + "</p>" +
        "<p>Total Marks: " + total + " / 300</p>" +
        "<p>Average: " + average.toFixed(2) + "%</p>" +
        "<p>Overall Result: " + grade + "</p>";
}

</script>

</body>
</html>

