<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Details</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{

min-height:100vh;

display:flex;
justify-content:center;
align-items:center;

background:
linear-gradient(rgba(0,0,0,.65),rgba(0,0,0,.65)),
url("https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=1600&q=80");

background-size:cover;
background-position:center;

padding:40px;

}

.container{

width:800px;

background:rgba(255,255,255,.08);

backdrop-filter:blur(15px);

border-radius:25px;

padding:40px;

color:white;

border:1px solid rgba(255,255,255,.2);

}

h1{

text-align:center;

margin-bottom:30px;

}

table{

width:100%;

border-collapse:collapse;

}

td{

padding:15px;

border-bottom:1px solid rgba(255,255,255,.2);

font-size:18px;

}

.label{

font-weight:bold;

width:35%;

}

.button{

display:inline-block;

margin-top:30px;

padding:15px 35px;

background:#1565C0;

color:white;

text-decoration:none;

border-radius:30px;

}

.button:hover{

background:#0D47A1;

}

</style>

</head>

<body>

<div class="container">

<h1>🎓 Student Details</h1>

<table>

<tr>
<td class="label">Student ID</td>
<td>${student.id}</td>
</tr>

<tr>
<td class="label">Name</td>
<td>${student.name}</td>
</tr>

<tr>
<td class="label">Father Name</td>
<td>${student.fatherName}</td>
</tr>

<tr>
<td class="label">Email</td>
<td>${student.email}</td>
</tr>

<tr>
<td class="label">Mobile</td>
<td>${student.mobile}</td>
</tr>

<tr>
<td class="label">Date of Birth</td>
<td>${student.dob}</td>
</tr>

<tr>
<td class="label">Gender</td>
<td>${student.gender}</td>
</tr>

<tr>
<td class="label">Course</td>
<td>${student.course}</td>
</tr>

<tr>
<td class="label">Percentage</td>
<td>${student.percentage}%</td>
</tr>

<tr>
<td class="label">Address</td>
<td>${student.address}</td>
</tr>

</table>

<div style="text-align:center">

<a href="students" class="button">⬅ Back to Student List</a>

</div>

</div>

</body>
</html>