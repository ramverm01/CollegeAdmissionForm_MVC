<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Course</title>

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

width:900px;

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
font-size:38px;

}

form{

display:grid;
grid-template-columns:repeat(2,1fr);
gap:20px;

}

.input-box{

display:flex;
flex-direction:column;

}

.input-box label{

margin-bottom:8px;
font-size:17px;

}

.input-box input,
.input-box select{

padding:12px;

border:none;

border-radius:10px;

outline:none;

font-size:16px;

}

.full{

grid-column:1/3;

}

.buttons{

grid-column:1/3;

display:flex;

justify-content:center;

gap:20px;

margin-top:20px;

}

button{

padding:14px 35px;

border:none;

border-radius:30px;

font-size:17px;

cursor:pointer;

}

.save{

background:#1565C0;

color:white;

}

.reset{

background:#d32f2f;

color:white;

}

.back{

background:#43A047;

color:white;

text-decoration:none;

padding:14px 35px;

border-radius:30px;

}

@media(max-width:768px){

form{

grid-template-columns:1fr;

}

.full{

grid-column:1;

}

.buttons{

grid-column:1;

flex-direction:column;

}

}

</style>

</head>

<body>

<div class="container">

<h1>📚 Add New Course</h1>

<form:form action="saveCourse"
method="post"
modelAttribute="course">

<div class="input-box">

<label>Course Name</label>

<form:input path="courseName"
placeholder="Enter Course Name"/>

</div>

<div class="input-box">

<label>Duration</label>

<form:input path="duration"
placeholder="Example: 4 Years"/>

</div>

<div class="input-box">

<label>Course Fees (₹)</label>

<form:input path="fees"
type="number"
step="0.01"
placeholder="Enter Fees"/>

</div>

<div class="input-box">

<label>Total Seats</label>

<form:input path="totalSeats"
type="number"
placeholder="Enter Total Seats"/>

</div>

<div class="input-box">

<label>Available Seats</label>

<form:input path="availableSeats"
type="number"
placeholder="Enter Available Seats"/>

</div>

<div class="input-box">

<label>Eligibility</label>

<form:select path="eligibility">

<form:option value="">Select Eligibility</form:option>
<form:option value="10th">10th</form:option>
<form:option value="12th">12th</form:option>
<form:option value="Diploma">Diploma</form:option>
<form:option value="Graduation">Graduation</form:option>

</form:select>

</div>

<div class="input-box full">

<label>Status</label>

<form:select path="status">

<form:option value="Active">🟢 Active</form:option>
<form:option value="Inactive">🔴 Inactive</form:option>

</form:select>

</div>

<div class="buttons">

<button type="submit" class="save">
💾 Save Course
</button>

<button type="reset" class="reset">
🔄 Reset
</button>

<a href="${pageContext.request.contextPath}/courses" class="back">
    ⬅ Back
</a>

</div>

</form:form>

</div>

</body>
</html>