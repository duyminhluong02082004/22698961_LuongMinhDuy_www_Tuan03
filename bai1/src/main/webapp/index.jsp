<%--
  Created by IntelliJ IDEA.
  User: Lương Minh Duy
  MSSV: 22698961
  Date: 9/4/2025
--%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registration Form</title>
    <style>
        body {
            background-color: #b2ebf2;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 20px;
        }
        h2 {
            text-align: center;
            color: #000;
        }
        form {
            width: 650px;
            margin: auto;
            background: #e0f7fa;
            padding: 20px;
            border-radius: 10px;
            border: 2px solid #000;
        }
        label {
            display: inline-block;
            width: 150px;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input[type="text"], input[type="email"], textarea, select {
            width: 250px;
            padding: 5px;
            margin-bottom: 10px;
            border: 1px solid #000;
            border-radius: 4px;
        }
        select {
            width: 80px;
            margin-right: 10px;
        }
        input[type="radio"], input[type="checkbox"] {
            margin-right: 10px;
        }
        textarea {
            resize: none;
            height: 50px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
            border: 2px solid #000;
        }
        th, td {
            border: 1px solid #000;
            padding: 5px;
            text-align: center;
        }
        th {
            background-color: #b2ebf2;
        }
        input[type="submit"], input[type="reset"] {
            padding: 10px 20px;
            margin: 0 10px;
            background-color: #b2ebf2;
            border: 1px solid #000;
            border-radius: 4px;
            cursor: pointer;
        }
        input[type="submit"]:hover, input[type="reset"]:hover {
            background-color: #e0f7fa;
        }
        .hobby-group, .course-group {
            margin-bottom: 15px;
        }
        table input[type="text"] {
            width: 90%;
            height: 25px;
        }
    </style>
</head>
<body>
<h2>Student Registration Form</h2>
<form action="registration-form" name="formDangKy" method="GET">
    <label>First name:</label>
    <input type="text" name="txtFName" maxlength="30" placeholder="(max 30 characters a-z and A-Z)"/><br/>

    <label>Last name:</label>
    <input type="text" name="txtLName" maxlength="30" placeholder="(max 30 characters a-z and A-Z)"/><br/>

    <label>Date of birth:</label>
    Day: <select name="day"><option value="">Day</option><option>1</option><option>2</option></select>
    Month: <select name="month"><option value="">Month</option><option>Jan</option><option>Feb</option></select>
    Year: <select name="year"><option value="">Year</option><option>2000</option><option>2001</option></select><br/>

    <label>Email:</label>
    <input type="email" name="txtEmail"/><br/>

    <label>Mobile number:</label>
    <input type="text" name="txtMobileNumber" maxlength="10" placeholder="(10 digit number)"/><br/>

    <label>Gender:</label>
    <input type="radio" name="gender" value="Male"/>Male
    <input type="radio" name="gender" value="Female"/>Female<br/>

    <label>Address:</label>
    <textarea name="txtAddress" rows="3" cols="30" placeholder="Enter address"></textarea><br/>

    <label>City:</label>
    <input type="text" name="txtCity" maxlength="30"/><br/>

    <label>Pin code:</label>
    <input type="text" name="txtPinCode" maxlength="6"/><br/>

    <label>State:</label>
    <input type="text" name="txtState" maxlength="30"/><br/>

    <label>Country:</label>
    <input type="text" name="txtCountry" value="VietNam" readonly/><br/>

    <label>Hobbies:</label><br/>
    <div class="hobby-group">
        <input type="checkbox" name="chkHobbies" value="Drawing"/>Drawing
        <input type="checkbox" name="chkHobbies" value="Singing"/>Singing
        <input type="checkbox" name="chkHobbies" value="Dancing"/>Dancing
        <input type="checkbox" name="chkHobbies" value="Sketching"/>Sketching
        <input type="checkbox" name="chkHobbies" value="Others"/>Others
        <input type="text" name="txtOtherHobby" placeholder="Other hobby"/>
    </div>

    <label>Qualification:</label><br/>
    <table>
        <tr>
            <th>Sl.No.</th>
            <th>Examination</th>
            <th>Board</th>
            <th>Percentage</th>
            <th>Year of Passing</th>
        </tr>
        <tr>
            <td>1</td>
            <td>Class X</td>
            <td><input type="text" name="boardX"/></td>
            <td><input type="text" name="percentX"/></td>
            <td><input type="text" name="yearX"/></td>
        </tr>
        <tr>
            <td>2</td>
            <td>Class XII</td>
            <td><input type="text" name="boardXII"/></td>
            <td><input type="text" name="percentXII"/></td>
            <td><input type="text" name="yearXII"/></td>
        </tr>
        <tr>
            <td>3</td>
            <td>Graduation</td>
            <td><input type="text" name="boardGrad"/></td>
            <td><input type="text" name="percentGrad"/></td>
            <td><input type="text" name="yearGrad"/></td>
        </tr>
        <tr>
            <td>4</td>
            <td>Masters</td>
            <td><input type="text" name="boardMaster"/></td>
            <td><input type="text" name="percentMaster"/></td>
            <td><input type="text" name="yearMaster"/></td>
        </tr>
    </table><br/>

    <label>Course applies for:</label><br/>
    <div class="course-group">
        <input type="radio" name="txtCourse" value="BCA"/>BCA
        <input type="radio" name="txtCourse" value="B.Com"/>B.Com
        <input type="radio" name="txtCourse" value="B.Sc"/>B.Sc
        <input type="radio" name="txtCourse" value="B.A"/>B.A
    </div>

    <center>
        <input type="submit" value="Submit"/>
        <input type="reset" value="Reset"/>
    </center>
</form>
</body>
</html>
