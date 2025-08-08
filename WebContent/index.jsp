<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>메인 페이지</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #333;
        }
        .container {
            text-align: center;
            background-color: #fff;
            padding: 50px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            max-width: 400px;
            width: 90%;
        }
        h1 {
            color: #2c3e50;
            margin-bottom: 30px;
        }
        .btn-group a {
            display: inline-block;
            text-decoration: none;
            color: #fff;
            font-weight: bold;
            padding: 12px 25px;
            margin: 10px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }
        .login-btn {
            background-color: #3498db;
        }
        .login-btn:hover {
            background-color: #2980b9;
        }
        .register-btn {
            background-color: #2ecc71;
        }
        .register-btn:hover {
            background-color: #27ae60;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>환영합니다!</h1>
        <div class="btn-group">
            <a href="login.jsp" class="login-btn">로그인</a>
            <a href="register.jsp" class="register-btn">회원가입</a>
        </div>
    </div>
</body>
</html>