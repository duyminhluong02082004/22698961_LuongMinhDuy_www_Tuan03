<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Result submit</title>
    <style>
        body { font-family: Arial, sans-serif; background:#f7fbff; }
        .card { width: 720px; margin: 24px auto; background: #ffffff; padding: 20px; border-radius: 12px; box-shadow: 0 2px 8px rgba(0,0,0,.08);}
        .row { margin: 6px 0; }
        .label { color:#555; width:160px; display:inline-block; }
        a { display:inline-block; margin-top:16px; }
    </style>
</head>
<body>
<div class="card">
    <!-- Dùng JSP actions: useBean + getProperty -->
    <jsp:useBean id="student" class="fit.se.bai1.entities.Student" scope="request" />

    <h2>Registration Result</h2>
    <div class="row"><span class="label">First name:</span>
        <jsp:getProperty name="student" property="firstName"/></div>
    <div class="row"><span class="label">Last name:</span>
        <jsp:getProperty name="student" property="lastName"/></div>
    <div class="row"><span class="label">Email:</span>
        <jsp:getProperty name="student" property="email"/></div>
    <div class="row"><span class="label">Mobile:</span>
        <jsp:getProperty name="student" property="mobileNumber"/></div>
    <div class="row"><span class="label">Gender:</span>
        <jsp:getProperty name="student" property="gender"/></div>
    <div class="row"><span class="label">Birthday:</span>
        <jsp:getProperty name="student" property="birthday"/></div>
    <div class="row"><span class="label">Address:</span>
        <jsp:getProperty name="student" property="address"/></div>
    <div class="row"><span class="label">City:</span>
        <jsp:getProperty name="student" property="city"/></div>
    <div class="row"><span class="label">Pin code:</span>
        <jsp:getProperty name="student" property="pinCode"/></div>
    <div class="row"><span class="label">State:</span>
        <jsp:getProperty name="student" property="state"/></div>
    <div class="row"><span class="label">Country:</span>
        <jsp:getProperty name="student" property="country"/></div>
    <div class="row"><span class="label">Hobbies:</span>
        <jsp:getProperty name="student" property="hobbiesText"/></div>
    <div class="row"><span class="label">Course:</span>
        <jsp:getProperty name="student" property="course"/></div>

    <a href="index.jsp">← Back to form</a>
</div>
</body>
</html>
