<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>College ERP Dashboard</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{
background:#eef2f7;
}

/* Sidebar */

.sidebar{

position:fixed;

left:0;

top:0;

width:260px;

height:100vh;

background:#0D47A1;

padding-top:20px;

box-shadow:3px 0 15px rgba(0,0,0,.2);

}

.logo{

color:white;

text-align:center;

font-size:28px;

font-weight:bold;

margin-bottom:35px;

}

.sidebar ul{

list-style:none;

}

.sidebar ul li{

margin:10px 0;

}

.sidebar ul li a{

display:block;

padding:15px 30px;

color:white;

text-decoration:none;

font-size:18px;

transition:.3s;

}

.sidebar ul li a:hover{

background:#1565C0;

padding-left:40px;

}

/* Main */

.main{

margin-left:260px;

padding:30px;

}

/* Navbar */

.navbar{

background:white;

padding:20px 30px;

border-radius:15px;

display:flex;

justify-content:space-between;

align-items:center;

box-shadow:0 5px 15px rgba(0,0,0,.08);

margin-bottom:30px;

}

.navbar h2{

color:#0D47A1;

font-size:30px;

}

.admin{

font-size:18px;

font-weight:bold;

color:#444;

}

/* Dashboard Cards */

.cards{

display:grid;

grid-template-columns:repeat(4,1fr);

gap:25px;

margin-top:20px;

}

.card{

background:white;

padding:30px;

border-radius:18px;

text-align:center;

box-shadow:0 8px 18px rgba(0,0,0,.08);

transition:.3s;

}

.card:hover{

transform:translateY(-8px);

}

.card .icon{

font-size:45px;

margin-bottom:15px;

}

.card h1{

font-size:42px;

color:#0D47A1;

margin-bottom:10px;

}

.card p{

font-size:18px;

font-weight:bold;

color:#555;

}

.blue{
border-left:8px solid #1565C0;
}

.green{
border-left:8px solid #2E7D32;
}

.orange{
border-left:8px solid #EF6C00;
}

.red{
border-left:8px solid #C62828;
}

/* Quick Actions */

.quick-actions{

display:grid;

grid-template-columns:repeat(4,1fr);

gap:20px;

margin-top:35px;

}

.action{

background:white;

padding:25px;

border-radius:18px;

text-align:center;

text-decoration:none;

color:#333;

font-weight:bold;

font-size:18px;

box-shadow:0 8px 18px rgba(0,0,0,.08);

transition:.3s;

}

.action:hover{

background:#1565C0;

color:white;

transform:translateY(-8px);

}

/* Recent Admission */

.table-box{

margin-top:40px;

background:white;

padding:25px;

border-radius:20px;

box-shadow:0 8px 18px rgba(0,0,0,.08);

}

.table-box h2{

margin-bottom:20px;

color:#0D47A1;

}

table{

width:100%;

border-collapse:collapse;

}

table th{

background:#1565C0;

color:white;

padding:15px;

}

table td{

padding:14px;

text-align:center;

border-bottom:1px solid #ddd;

}

table tr:hover{

background:#f5f5f5;

}

.footer{

margin-top:35px;

background:white;

padding:20px;

border-radius:15px;

text-align:center;

font-weight:bold;

color:#666;

box-shadow:0 8px 18px rgba(0,0,0,.08);

}

@media(max-width:1200px){

.cards{
grid-template-columns:repeat(2,1fr);
}

.quick-actions{
grid-template-columns:repeat(2,1fr);
}

}

@media(max-width:768px){

.sidebar{
width:80px;
}

.sidebar .logo{
font-size:18px;
}

.sidebar ul li a{
font-size:14px;
padding:15px 10px;
}

.main{
margin-left:80px;
}

.cards{
grid-template-columns:1fr;
}

.quick-actions{
grid-template-columns:1fr;
}

.navbar{
flex-direction:column;
gap:10px;
}

}

</style>

</head>

<body>

<!-- Sidebar -->

<div class="sidebar">

    <div class="logo">
        🎓 College ERP
    </div>

    <ul>

        <li>
            <a href="${pageContext.request.contextPath}/dashboard">
                🏠 Dashboard
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/admission">
                📝 New Admission
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/students">
                👨 Students
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/courses">
                📚 Courses
            </a>
        </li>

        <li>
            <a href="#">
                💰 Fees
            </a>
        </li>

        <li>
            <a href="#">
                📊 Reports
            </a>
        </li>

        <li>
            <a href="#">
                ⚙ Settings
            </a>
        </li>

        <li>
            <a href="${pageContext.request.contextPath}/home">
                🚪 Logout
            </a>
        </li>

    </ul>

</div>

<!-- Main Content -->

<div class="main">

    <!-- Navbar -->

    <div class="navbar">

        <h2>🏫 College Admission Management System</h2>

        <div class="admin">
            👤 Welcome Admin
        </div>

    </div>

    <!-- Dashboard Cards -->

    <div class="cards">

        <div class="card blue">

            <div class="icon">👨‍🎓</div>

            <h1>${totalStudents}</h1>

            <p>Total Students</p>

        </div>

        <div class="card green">

            <div class="icon">🟢</div>

            <h1>92</h1>

            <p>Approved Students</p>

        </div>

        <div class="card orange">

            <div class="icon">🟡</div>

            <h1>18</h1>

            <p>Pending Students</p>

        </div>

        <div class="card red">

            <div class="icon">🔴</div>

            <h1>5</h1>

            <p>Rejected Students</p>

        </div>

    </div>

    <!-- Quick Actions -->

    <h2 style="margin-top:40px;color:#0D47A1;">
        ⚡ Quick Actions
    </h2>

    <div class="quick-actions">

        <a href="${pageContext.request.contextPath}/admission" class="action">
            ➕<br><br>
            New Admission
        </a>

        <a href="${pageContext.request.contextPath}/students" class="action">
            👨<br><br>
            View Students
        </a>

        <a href="${pageContext.request.contextPath}/courses" class="action">
            📚<br><br>
            Manage Courses
        </a>

        <a href="#" class="action">
            📄<br><br>
            Download Report
        </a>

    </div>

    <!-- Recent Admissions -->

    <div class="table-box">

        <h2>📋 Recent Admissions</h2>

        <table>

            <tr>
                <th>Admission No</th>
                <th>Student Name</th>
                <th>Course</th>
                <th>Status</th>
            </tr>

            <tr>
                <td>ADM2026001</td>
                <td>Ram Verma</td>
                <td>B.Tech</td>
                <td style="color:orange;font-weight:bold;">Pending</td>
            </tr>

            <tr>
                <td>ADM2026002</td>
                <td>Rahul Sharma</td>
                <td>MBA</td>
                <td style="color:green;font-weight:bold;">Approved</td>
            </tr>

            <tr>
                <td>ADM2026003</td>
                <td>Priya Singh</td>
                <td>BCA</td>
                <td style="color:red;font-weight:bold;">Rejected</td>
            </tr>

            <tr>
                <td>ADM2026004</td>
                <td>Amit Kumar</td>
                <td>B.Com</td>
                <td style="color:green;font-weight:bold;">Approved</td>
            </tr>

            <tr>
                <td>ADM2026005</td>
                <td>Neha Verma</td>
                <td>MCA</td>
                <td style="color:orange;font-weight:bold;">Pending</td>
            </tr>

        </table>

    </div>

    <!-- Footer -->

    <div class="footer">

        © 2026 College Admission Management System |
        Developed by <b>Ram Verma</b>

    </div>

</div>

</body>
</html>