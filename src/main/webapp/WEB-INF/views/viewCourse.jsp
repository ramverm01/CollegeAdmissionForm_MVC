<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Course</title>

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

border:1px solid rgba(255,255,255,.2);

border-radius:25px;

padding:40px;

color:white;

}

h1{

text-align:center;

margin-bottom:30px;

font-size:40px;

}

table{

width:100%;

border-collapse:collapse;

}

table tr{

border-bottom:1px solid rgba(255,255,255,.2);

}

table td{

padding:18px;

font-size:18px;

}

.title{

font-weight:bold;

width:35%;

color:#90CAF9;

}

.value{

color:white;

}

.buttons{

margin-top:35px;

display:flex;

justify-content:center;

gap:20px;

}

.button{

text-decoration:none;

padding:14px 30px;

border-radius:30px;

color:white;

font-size:17px;

}

.edit{

background:#43A047;

}

.back{

background:#1565C0;

}

.edit:hover{

background:#2E7D32;

}

.back:hover{

background:#0D47A1;

}

</style>

</head>

<body>

<div class="container">

<h1>📚 Course Details</h1>

<table>

<tr>

<td class="title">Course ID</td>

<td class="value">${course.id}</td>

</tr>

<tr>

<td class="title">Course Name</td>

<td class="value">${course.courseName}</td>

</tr>

<tr>

<td class="title">Duration</td>

<td class="value">${course.duration}</td>

</tr>

<tr>

<td class="title">Fees</td>

<td class="value">₹ ${course.fees}</td>

</tr>

<tr>

<td class="title">Total Seats</td>

<td class="value">${course.totalSeats}</td>

</tr>

<tr>

<td class="title">Available Seats</td>

<td class="value">${course.availableSeats}</td>

</tr>

<tr>

<td class="title">Eligibility</td>

<td class="value">${course.eligibility}</td>

</tr>

<tr>

<td class="title">Status</td>

<td class="value">${course.status}</td>

</tr>

</table>

<div class="buttons">

<a href="${pageContext.request.contextPath}/editCourse/${course.id}" class="button edit">

✏ Edit Course

</a>

<a href="${pageContext.request.contextPath}/courses" class="button back">

⬅ Back

</a>

</div>

</div>

</body>
</html>