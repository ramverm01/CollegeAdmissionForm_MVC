<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>College Admission Portal</title>

<script>

function openChat(){

document.getElementById("chatBox").style.display="block";

}

function closeChat(){

document.getElementById("chatBox").style.display="none";

}

function sendMessage(){

let input=document.getElementById("userInput");

let question=input.value.trim();

if(question=="") return;

let body=document.getElementById("chatBody");

body.innerHTML+=
"<div class='message user'>"+question+"</div>";

let answer=getAnswer(question.toLowerCase());

body.innerHTML+=
"<div class='message bot'>"+answer+"</div>";

input.value="";

body.scrollTop=body.scrollHeight;

}

function getAnswer(question){

	question = question.toLowerCase().trim();


	// Greetings

	if(question.includes("hi") ||
	   question.includes("hello") ||
	   question.includes("hii") ||
	   question.includes("hey"))
	{
	    return "👋 Hello! Welcome to College Admission Portal.<br><br>How can I help you today?<br><br>• Admission<br>• Courses<br>• Fees<br>• Hostel<br>• Placement<br>• Scholarship";
	}


	// Apply

	if(question.includes("apply") ||
	   question.includes("application") ||
	   question.includes("admission") ||
	   question.includes("join") ||
	   question.includes("register"))
	{
	    return "🎓 Admission is Open!<br><br>Click the <b>'Apply For Admission'</b> button on the home page and fill out the admission form.";
	}


	// Fees

	if(question.includes("fee") ||
	   question.includes("fees") ||
	   question.includes("cost"))
	{
	    return "💰 Course fees depend on the selected program.<br><br>Please visit the Admission page or contact the admission office.";
	}


	// Courses

	if(question.includes("course") ||
	   question.includes("courses") ||
	   question.includes("branch"))
	{
	    return "📚 Available Courses:<br><br>• B.Tech<br>• BCA<br>• MCA<br>• MBA<br>• BBA<br>• B.Com";
	}


	// Hostel

	if(question.includes("hostel") ||
	   question.includes("room"))
	{
	    return "🏠 Yes, hostel facilities are available for both boys and girls.";
	}


	// Placement

	if(question.includes("placement") ||
	   question.includes("job") ||
	   question.includes("company"))
	{
	    return "💼 Our college provides 98% placement support with top companies.";
	}


	// Scholarship

	if(question.includes("scholarship"))
	{
	    return "🎓 Scholarships are available for meritorious and eligible students.";
	}


	// Documents

	if(question.includes("document") ||
	   question.includes("certificate"))
	{
	    return "📄 Required Documents:<br><br>✔ Aadhaar Card<br>✔ 10th Marksheet<br>✔ 12th Marksheet<br>✔ Transfer Certificate<br>✔ Passport Size Photo";
	}


	// Contact

	if(question.includes("contact") ||
	   question.includes("phone") ||
	   question.includes("email"))
	{
	    return "📞 Contact Us:<br><br>Phone: +91-9876543210<br>Email: admission@college.com";
	}


	// College

	if(question.includes("college"))
	{
	    return "🏫 Welcome to College Admission Portal. We provide quality education with experienced faculty and excellent placements.";
	}


	// Thanks

	if(question.includes("thank"))
	{
	    return "😊 You're welcome! Happy to help.";
	}


	// Bye

	if(question.includes("bye"))
	{
	    return "👋 Thank you for visiting. Have a great day!";
	}


	// Default Answer

	return "🤖 Sorry, I couldn't understand your question.<br><br>You can ask me about:<br><br>🎓 Admission<br>📚 Courses<br>💰 Fees<br>🏠 Hostel<br>💼 Placement<br>🎓 Scholarship<br>📄 Documents<br>📞 Contact";
	}
</script>
<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{

height:100vh;

background:
linear-gradient(rgba(0,0,0,.65),rgba(0,0,0,.65)),
url("https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?auto=format&fit=crop&w=1600&q=80");

background-size:cover;
background-position:center;

display:flex;
justify-content:center;
align-items:center;

overflow:hidden;

}

.container{

width:900px;

background:rgba(255,255,255,.08);

backdrop-filter:blur(15px);

border:1px solid rgba(255,255,255,.2);

border-radius:25px;

padding:60px;

color:white;

text-align:center;

animation:fade 1.5s;

}

@keyframes fade{

from{

opacity:0;
transform:translateY(60px);

}

to{

opacity:1;
transform:translateY(0);

}

}

.logo{

font-size:65px;

}

h1{

margin-top:20px;

font-size:48px;

letter-spacing:2px;

}

h3{

margin-top:20px;

font-weight:400;

line-height:35px;

color:#f1f1f1;

}

.button{

display:inline-block;

margin-top:40px;

padding:18px 50px;

background:#1565C0;

color:white;

text-decoration:none;

font-size:22px;

border-radius:40px;

transition:.4s;

}

.button:hover{

background:#0D47A1;

transform:translateY(-6px);

box-shadow:0 15px 30px rgba(0,0,0,.4);

}

.cards{

display:flex;

justify-content:space-between;

margin-top:60px;

}

.card{

width:220px;

padding:25px;

background:rgba(255,255,255,.12);

border-radius:20px;

transition:.4s;

}

.card:hover{

transform:translateY(-10px);

background:rgba(255,255,255,.18);

}

.number{

font-size:40px;

font-weight:bold;

margin-bottom:10px;

}

.footer{

margin-top:50px;

font-size:14px;

color:#ddd;

}

/* Chat Icon */

#chatIcon{

position:fixed;
right:25px;
bottom:25px;

width:65px;
height:65px;

border-radius:50%;
background:#1565C0;

color:white;
font-size:32px;

display:flex;
justify-content:center;
align-items:center;

cursor:pointer;

box-shadow:0 8px 20px rgba(0,0,0,.4);

z-index:999;

}

/* Chat Box */

#chatBox{

display:none;

position:fixed;

right:25px;
bottom:100px;

width:360px;
height:500px;

background:white;

border-radius:20px;

overflow:hidden;

box-shadow:0 20px 40px rgba(0,0,0,.3);

z-index:999;

}

.chat-header{

background:#1565C0;

color:white;

padding:18px;

font-size:20px;

display:flex;
justify-content:space-between;

}

#chatBody{

height:360px;

overflow-y:auto;

padding:15px;

background:#f5f5f5;

}

.message{

margin:10px 0;

padding:12px;

border-radius:12px;

max-width:85%;

}

.user{

background:#1565C0;

color:white;

margin-left:auto;

}

.bot{

background:#E3F2FD;

color:black;

}

.chat-input{

display:flex;

}

.chat-input input{

flex:1;

padding:15px;

border:none;

outline:none;

font-size:16px;

}

.chat-input button{

width:90px;

background:#1565C0;

color:white;

border:none;

cursor:pointer;

}

</style>

</head>

<body>

<div class="container">

<div class="logo">🎓</div>

<h1>College Admission Portal</h1>

<h3>
Modern Student Admission Management System<br>
Built using Spring MVC • Spring JDBC • MySQL
</h3>

<a href="admission" class="button">
Apply For Admission →
</a>

<div class="cards">

<div class="card">

<div class="number">100+</div>

Students Enrolled

</div>

<div class="card">

<div class="number">15+</div>

Professional Courses

</div>

<div class="card">

<div class="number">98%</div>

Placement Support

</div>

</div>

<div class="footer">

© 2026 College Admission Portal | Developed by Ram Pravesh Verma

</div>

</div>
<!-- Chat Bot -->

<div id="chatIcon" onclick="openChat()">
    💬
</div>

<div id="chatBox">

    <div class="chat-header">
        College Assistant
        <span onclick="closeChat()" style="cursor:pointer;">✖</span>
    </div>

    <div id="chatBody"></div>

    <div class="chat-input">

        <input type="text"
               id="userInput"
               placeholder="Ask your question..."
               onkeypress="if(event.key==='Enter')sendMessage()">

        <button onclick="sendMessage()">Send</button>

    </div>

</div>
</body>
</html>