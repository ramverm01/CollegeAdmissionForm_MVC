<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student List</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{

min-height:100vh;

background:
linear-gradient(rgba(0,0,0,.65),rgba(0,0,0,.65)),
url("https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=1600&q=80");

background-size:cover;
background-position:center;

padding:40px;

}

.container{

width:98%;

margin:auto;

background:rgba(255,255,255,.08);

backdrop-filter:blur(15px);

border:1px solid rgba(255,255,255,.2);

border-radius:25px;

padding:35px;

color:white;

}

.header{

display:flex;

justify-content:space-between;

align-items:center;

margin-bottom:30px;

}

.header h1{

font-size:40px;

}

.button{

text-decoration:none;

padding:12px 25px;

background:#1565C0;

color:white;

border-radius:30px;

margin-left:10px;

}

.button:hover{

background:#0D47A1;

}

.search-box{

display:flex;

justify-content:center;

align-items:center;

gap:10px;

margin:25px 0;

}

.search-box input{

width:350px;

padding:12px;

border:none;

border-radius:30px;

outline:none;

font-size:16px;

}

.search-btn{

padding:12px 25px;

border:none;

border-radius:30px;

background:#2E7D32;

color:white;

font-size:16px;

cursor:pointer;

}

.search-btn:hover{

background:#1B5E20;

}

.reset-btn{

padding:12px 25px;

border-radius:30px;

background:#E53935;

color:white;

text-decoration:none;

font-size:16px;

}

.reset-btn:hover{

background:#C62828;

}

table{

width:100%;

border-collapse:collapse;

margin-top:20px;

}

th{

background:#1565C0;

padding:15px;

}

td{

padding:12px;

text-align:center;

background:rgba(255,255,255,.08);

}

tr:nth-child(even){

background:rgba(255,255,255,.05);

}

.edit{

background:#43A047;

padding:8px 18px;

border-radius:20px;

text-decoration:none;

color:white;

}

.delete{

background:#E53935;

padding:8px 18px;

border-radius:20px;

text-decoration:none;

color:white;

}

.empty{

padding:30px;

font-size:22px;

text-align:center;

}

.footer{

margin-top:30px;

text-align:center;

font-size:15px;

color:#ddd;

}

</style>

</head>

<body>

<div class="container">

<div class="header">

<h1>🎓 Student Admission List</h1>

<div>

<a href="${pageContext.request.contextPath}/home" class="button">
🏠 Home
</a>

<a href="${pageContext.request.contextPath}/admission" class="button">
➕ New Admission
</a>

</div>

</div>

<!-- Search Box -->

<form action="searchStudent" method="get" class="search-box">

<input
type="text"
name="keyword"
placeholder="🔍 Search by Name, Email, Mobile or Course"
required>

<button type="submit" class="search-btn">
🔍 Search
</button>

<a href="${pageContext.request.contextPath}/students" class="reset-btn">
🔄 Reset
</a>

</form>

<table>

<tr>

<th>ID</th>
<th>Name</th>
<th>Father</th>
<th>Mother</th>
<th>Email</th>
<th>Mobile</th>
<th>Course</th>
<th>Qualification</th>
<th>Percentage</th>
<th>City</th>
<th>State</th>
<th>Status</th>
<th>Edit</th>
<th>Delete</th>

</tr>

<c:choose>

<c:when test="${not empty students}">

<c:forEach var="student" items="${students}">

<tr>

<td>${student.id}</td>

<td>${student.name}</td>

<td>${student.fatherName}</td>

<td>${student.motherName}</td>

<td>${student.email}</td>

<td>${student.mobile}</td>

<td>${student.course}</td>

<td>${student.qualification}</td>

<td>${student.percentage}%</td>

<td>${student.city}</td>

<td>${student.state}</td>

<td>${student.admissionStatus}</td>
<td>

<a href="edit/${student.id}" class="edit">
✏ Edit
</a>

</td>

<td>

<a href="delete/${student.id}"
class="delete"
onclick="return confirm('Are you sure you want to delete this student?');">
🗑 Delete
</a>

</td>

</tr>

</c:forEach>

</c:when>

<c:otherwise>

<tr>

<td colspan="14" class="empty">

No Students Found

</td>

</tr>

</c:otherwise>

</c:choose>

</table>

<div class="footer">

© 2026 College Admission Portal | Developed by <b>Ram Verma</b>

</div>

</div>

</body>
</html>

