<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>로그인</title>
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
            background-color: #fff;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.15);
            max-width: 400px;
            width: 90%;
            text-align: center;
        }
        h1 {
            color: #2c3e50;
            margin-bottom: 20px;
        }
        .form-group {
            margin-bottom: 15px;
            text-align: left;
        }
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        .form-group input {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            box-sizing: border-box; /* 패딩이 너비에 포함되도록 설정 */
        }
        .btn-login {
            width: 100%;
            padding: 12px;
            background-color: #3498db;
            color: #fff;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        .btn-login:hover {
            background-color: #2980b9;
        }
        .link-register {
            display: block;
            margin-top: 20px;
            text-decoration: none;
            color: #3498db;
        }
        .link-register:hover {
            text-decoration: underline;
        }
        .error-message {
            color: #e74c3c;
            margin-bottom: 15px;
            font-weight: bold;
        }
        .success-message {
            color: #2ecc71;
            margin-bottom: 15px;
            font-weight: bold;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>로그인</h1>
        <%
            String msg = request.getParameter("msg");
            if (msg != null) {
                if (msg.equals("fail")) {
        %>
                    <div class="error-message">
                        로그인에 실패했습니다. 아이디와 비밀번호를 확인해주세요.
                    </div>
        <%
                } else if (msg.equals("success")) {
        %>
                    <div class="success-message">
                        회원가입이 완료되었습니다. 로그인해주세요.
                    </div>
        <%
                }
            }
        %>
        <form action="UserController" method="post">
            <input type="hidden" name="command" value="login">
            <div class="form-group">
                <label for="userId">아이디</label>
                <input type="text" id="userId" name="userId" required>
            </div>
            <div class="form-group">
                <label for="password">비밀번호</label>
                <input type="password" id="password" name="password" required>
            </div>
            <button type="submit" class="btn-login">로그인</button>
        </form>
        <a href="register.jsp" class="link-register">계정이 없으신가요? 회원가입</a>
    </div>
</body>
</html>