<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>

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

width:1100px;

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
.input-box select,
.input-box textarea{

padding:12px;

border:none;

border-radius:10px;

outline:none;

font-size:16px;

}

textarea{

resize:none;

height:90px;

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

padding:14px 40px;

border:none;

border-radius:30px;

font-size:17px;

cursor:pointer;

}

.update{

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

padding:14px 40px;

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

<h1>✏ Update Student Details</h1>

<form:form action="${pageContext.request.contextPath}/updateStudent"
           method="post"
           modelAttribute="student">

<form:hidden path="id"/>

<div class="input-box">
<label>Student Name</label>
<form:input path="name"/>
</div>

<div class="input-box">
<label>Father Name</label>
<form:input path="fatherName"/>
</div>

<div class="input-box">
<label>Mother Name</label>
<form:input path="motherName"/>
</div>

<div class="input-box">
<label>Email</label>
<form:input path="email"/>
</div>

<div class="input-box">
<label>Mobile</label>
<form:input path="mobile" maxlength="10"/>
</div>

<div class="input-box">
<label>Date of Birth</label>
<form:input path="dob" type="date"/>
</div>

<div class="input-box">
<label>Gender</label>

<form:select path="gender">

<form:option value="Male">Male</form:option>
<form:option value="Female">Female</form:option>
<form:option value="Other">Other</form:option>

</form:select>

</div>

<div class="input-box">
<label>Course</label>

<form:select path="course">

<form:option value="B.Tech">B.Tech</form:option>
<form:option value="BCA">BCA</form:option>
<form:option value="MCA">MCA</form:option>
<form:option value="MBA">MBA</form:option>
<form:option value="BBA">BBA</form:option>
<form:option value="B.Com">B.Com</form:option>

</form:select>

</div>

<div class="input-box">
<label>Qualification</label>

<form:select path="qualification">

<form:option value="12th">12th</form:option>
<form:option value="Diploma">Diploma</form:option>
<form:option value="Graduation">Graduation</form:option>

</form:select>

</div>

<div class="input-box">
<label>Percentage</label>
<form:input path="percentage" type="number" step="0.01"/>
</div>
<div class="input-box full">
<label>Address</label>
<form:textarea path="address"/>
</div>

<div class="input-box">
<label>City</label>
<form:input path="city"/>
</div>

<div class="input-box">
<label>State</label>
<form:input path="state"/>
</div>

<div class="input-box">
<label>Pincode</label>
<form:input path="pincode" maxlength="6"/>
</div>

<div class="input-box">
<label>Admission Status</label>

<form:select path="admissionStatus">

<form:option value="Pending">Pending</form:option>
<form:option value="Approved">Approved</form:option>
<form:option value="Rejected">Rejected</form:option>

</form:select>

</div>

<div class="input-box">
<label>Admission Date</label>
<form:input path="admissionDate" type="date"/>
</div>

<div class="buttons">

<button type="submit" class="update">
Update
</button>

<button type="reset" class="reset">
Reset
</button>

<a href="${pageContext.request.contextPath}/students" class="back">
    Back
</a>

</div>

</form:form>

</div>

</body>
</html>

