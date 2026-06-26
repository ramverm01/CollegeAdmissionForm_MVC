<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admission Submitted</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{

height:100vh;

display:flex;
justify-content:center;
align-items:center;

background:
linear-gradient(rgba(0,0,0,.65),rgba(0,0,0,.65)),
url("https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=1600&q=80");

background-size:cover;
background-position:center;

}

.container{

width:700px;

background:rgba(255,255,255,.08);

backdrop-filter:blur(15px);

border:1px solid rgba(255,255,255,.2);

border-radius:25px;

padding:50px;

text-align:center;

color:white;

animation:fade 1s ease;

}

@keyframes fade{

from{

opacity:0;
transform:translateY(40px);

}

to{

opacity:1;
transform:translateY(0);

}

}

.success{

font-size:90px;

margin-bottom:20px;

animation:bounce 1.5s infinite;

}

@keyframes bounce{

0%{transform:translateY(0);}
50%{transform:translateY(-10px);}
100%{transform:translateY(0);}

}

h1{

font-size:42px;

margin-bottom:20px;

color:#4CAF50;

}

.message{

font-size:22px;

line-height:35px;

margin-bottom:35px;

}

.details{

background:rgba(255,255,255,.12);

padding:20px;

border-radius:15px;

margin-bottom:35px;

font-size:18px;

line-height:35px;

}

.button{

display:inline-block;

margin:10px;

padding:15px 35px;

background:#1565C0;

color:white;

text-decoration:none;

border-radius:35px;

font-size:18px;

transition:.4s;

}

.button:hover{

background:#0D47A1;

transform:translateY(-5px);

box-shadow:0 12px 20px rgba(0,0,0,.3);

}

.footer{

margin-top:35px;

font-size:14px;

color:#ddd;

}

</style>

</head>

<body>

<div class="container">

<div class="success">
✅
</div>

<h1>Admission Submitted Successfully!</h1>

<div class="message">

${msg}

</div>

<div class="details">

🎓 Thank you for submitting your admission application.<br><br>

Our admission team will verify your details and contact you soon.<br><br>

Please keep your registered email and mobile number active.

</div>

<a href="home" class="button">
🏠 Home
</a>

<a href="admission" class="button">
➕ New Admission
</a>

<a href="students" class="button">
📋 View Students
</a>

<div class="footer">

© 2026 College Admission Portal | Developed by <b>Ram Verma</b>

</div>

</div>

</body>
</html>