<%@ page language="java" contentType="text/html;charset=UTF-8" %>
<%@ page import="javax.servlet.http.*, java.io.*" %>
<html>
<head>
    <title>Personal Profile</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f5f5f5;
            min-height: 100vh;
            padding: 40px 20px;
            line-height: 1.6;
        }
        .profile-container {
            max-width: 700px;
            margin: 0 auto;
            background: #fff;
            padding: 0;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
        }
        .profile-header {
            background: #0066cc;
            padding: 40px;
            text-align: center;
            color: white;
        }
        h2 {
            font-size: 32px;
            font-weight: 700;
            letter-spacing: 1px;
            text-transform: uppercase;
        }
        .profile-content {
            padding: 40px;
        }
        .row {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }
        .field {
            flex: 1;
            background: #f8f9fa;
            padding: 20px;
            border-radius: 12px;
            border-left: 4px solid #0066cc;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .field:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 16px rgba(0, 102, 204, 0.2);
        }
        .field.full {
            flex: 100%;
        }
        p {
            margin: 0;
            color: #2c3e50;
            font-size: 15px;
        }
        .label {
            display: block;
            font-weight: 600;
            color: #0066cc;
            margin-bottom: 8px;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        a {
            display: block;
            width: calc(100% - 80px);
            margin: 20px 40px 40px;
            padding: 15px;
            background: #0066cc;
            color: white;
            text-align: center;
            text-decoration: none;
            font-weight: 600;
            border-radius: 50px;
            cursor: pointer;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            box-shadow: 0 4px 15px rgba(0, 102, 204, 0.4);
        }
        a:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(0, 102, 204, 0.6);
            background: #002041;
        }
    </style>
</head>
<body>
    <div class="profile-container">
        <div class="profile-header">
            <h2>Personal Profile</h2>
        </div>
        <div class="profile-content">
            <div class="row">
                <div class="field">
                    <span class="label">Full Name</span>
                    <p><%= session.getAttribute("name") %></p>
                </div>
                <div class="field">
                    <span class="label">Student ID</span>
                    <p><%= session.getAttribute("studentId") %></p>
                </div>
            </div>
            <div class="row">
                <div class="field">
                    <span class="label">Program</span>
                    <p><%= session.getAttribute("program") %></p>
                </div>
                <div class="field">
                    <span class="label">Email</span>
                    <p><%= session.getAttribute("email") %></p>
                </div>
            </div>
            <div class="row">
                <div class="field full">
                    <span class="label">Hobbies</span>
                    <p><%= session.getAttribute("hobbies") %></p>
                </div>
            </div>
            <div class="row">
                <div class="field full">
                    <span class="label">Introduction</span>
                    <p><%= session.getAttribute("intro") %></p>
                </div>
            </div>
        </div>
        <a href="profile_form.html">Back to Form</a>
    </div>
</body>
</html>
