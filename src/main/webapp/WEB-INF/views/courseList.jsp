<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Course Management</title>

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

font-size:38px;

}

.buttons{

display:flex;

gap:10px;

}

.button{

text-decoration:none;

padding:12px 25px;

background:#1565C0;

color:white;

border-radius:30px;

transition:.3s;

}

.button:hover{

background:#0D47A1;

}

.search{

margin:25px 0;

display:flex;

justify-content:flex-end;

}

.search input{

width:320px;

padding:12px;

border:none;

border-radius:10px;

outline:none;

font-size:16px;

}

table{

width:100%;

border-collapse:collapse;

margin-top:20px;

}

th{

background:#1565C0;

padding:15px;

font-size:17px;

}

td{

padding:14px;

text-align:center;

background:rgba(255,255,255,.08);

}

tr:nth-child(even){

background:rgba(255,255,255,.05);

}

.view{

background:#8E24AA;

padding:8px 16px;

border-radius:20px;

text-decoration:none;

color:white;

margin-right:5px;

}

.edit{

background:#43A047;

padding:8px 16px;

border-radius:20px;

text-decoration:none;

color:white;

margin-right:5px;

}

.delete{

background:#E53935;

padding:8px 16px;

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

<h1>📚 Course Management</h1>

<div class="buttons">

<a href="dashboard" class="button">🏠 Dashboard</a>

<a href="addCourse" class="button">➕ Add Course</a>

</div>

</div>

<div class="search">

<input type="text"
placeholder="🔍 Search Course...">

</div>

<table>

<tr>

<th>ID</th>

<th>Course Name</th>

<th>Duration</th>

<th>Fees</th>

<th>Total Seats</th>

<th>Available Seats</th>

<th>Eligibility</th>

<th>Status</th>

<th>View</th>

<th>Edit</th>

<th>Delete</th>

</tr>
<c:choose>

<c:when test="${not empty courses}">

<c:forEach var="course" items="${courses}">

<tr>

<td>${course.id}</td>

<td>${course.courseName}</td>

<td>${course.duration}</td>

<td>₹ ${course.fees}</td>

<td>${course.totalSeats}</td>

<td>${course.availableSeats}</td>

<td>${course.eligibility}</td>

<td>

<c:choose>

<c:when test="${course.status=='Active'}">

<span style="color:lime;font-weight:bold;">
🟢 Active
</span>

</c:when>

<c:otherwise>

<span style="color:red;font-weight:bold;">
🔴 Inactive
</span>

</c:otherwise>

</c:choose>

</td>

<td>

<a href="viewCourse/${course.id}" class="view">

👁 View

</a>

</td>

<td>

<a href="editCourse/${course.id}" class="edit">

✏ Edit

</a>

</td>

<td>

<a href="deleteCourse/${course.id}"

class="delete"

onclick="return confirm('Are you sure you want to delete this course?');">

🗑 Delete

</a>

</td>

</tr>

</c:forEach>

</c:when>

<c:otherwise>

<tr>

<td colspan="11" class="empty">

No Course Available

</td>

</tr>

</c:otherwise>

</c:choose>

</table>

<div class="footer">

© 2026 College Admission Management System |
Developed by <b>Ram Verma</b>

</div>

</div>

</body>
</html>