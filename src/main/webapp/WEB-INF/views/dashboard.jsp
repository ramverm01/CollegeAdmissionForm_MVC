<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>College Dashboard</title>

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

width:95%;
margin:auto;

background:rgba(255,255,255,.08);

backdrop-filter:blur(15px);

border:1px solid rgba(255,255,255,.2);

border-radius:20px;

padding:30px;

color:white;

}

h1{

text-align:center;

margin-bottom:35px;

font-size:42px;

}

.cards{

display:grid;

grid-template-columns:repeat(4,1fr);

gap:20px;

margin-bottom:40px;

}

.card{

background:rgba(255,255,255,.12);

padding:30px;

border-radius:20px;

text-align:center;

transition:.4s;

}

.card:hover{

transform:translateY(-8px);

background:rgba(255,255,255,.18);

}

.card h2{

font-size:45px;

margin-bottom:10px;

}

.card p{

font-size:20px;

}

.menu{

display:grid;

grid-template-columns:repeat(3,1fr);

gap:20px;

}

.menu a{

text-decoration:none;

background:#1565C0;

color:white;

padding:20px;

border-radius:15px;

text-align:center;

font-size:20px;

transition:.3s;

}

.menu a:hover{

background:#0D47A1;

transform:scale(1.03);

}

.footer{

margin-top:40px;

text-align:center;

font-size:15px;

color:#ddd;

}

@media(max-width:900px){

.cards{

grid-template-columns:repeat(2,1fr);

}

.menu{

grid-template-columns:1fr;

}

}

</style>

</head>

<body>

<div class="container">

<h1>🎓 College Admission Dashboard</h1>

<div class="cards">

<div class="card">
<h2>${totalStudents}</h2>
<p>Total Students</p>
</div>

<div class="card">
<h2>6</h2>
<p>Courses</p>
</div>

<div class="card">
<h2>98%</h2>
<p>Placement</p>
</div>

<div class="card">
<h2>2026</h2>
<p>Admission Year</p>
</div>

</div>

<div class="menu">

<a href="home">
🏠 Home
</a>

<a href="admission">
🎓 New Admission
</a>

<a href="students">
📋 Student List
</a>

<a href="dashboard">
📊 Dashboard
</a>

<a href="contact">
📞 Contact
</a>

<a href="about">
ℹ About College
</a>

</div>

<div class="footer">

© 2026 College Admission Portal | Developed by <b>Ram Pravesh Verma</b>

</div>

</div>

</body>
</html>