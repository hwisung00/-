<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User, model.Post, java.util.List" %>

<%
    // 로그인 상태 확인 및 사용자 정보 가져오기
    User loggedInUser = (User) session.getAttribute("loggedInUser");
    if (loggedInUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // PostController에서 전달받은 게시글 목록을 가져옵니다.
    List<Post> posts = (List<Post>) request.getAttribute("posts");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>일정 관리</title>
    <style>
        /* 전역 스타일 */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f7f6;
            margin: 0;
            padding: 20px;
            color: #333;
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: #fff;
            padding: 20px 40px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }
        h1, h3 {
            color: #2c3e50;
        }

        /* 헤더 및 로그아웃 버튼 */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 2px solid #ecf0f1;
            padding-bottom: 10px;
            margin-bottom: 20px;
        }
        .logout-btn {
            text-decoration: none;
            color: #fff;
            background-color: #e74c3c;
            padding: 8px 15px;
            border-radius: 5px;
            font-weight: bold;
        }
        .logout-btn:hover {
            background-color: #c0392b;
        }

        /* 검색 폼 */
        .search-form {
            display: flex;
            margin-bottom: 20px;
        }
        .search-form input[type="text"] {
            flex-grow: 1;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
        }
        .search-form button {
            padding: 10px 20px;
            background-color: #3498db;
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-left: 10px;
            font-size: 16px;
        }
        .search-form button:hover {
            background-color: #2980b9;
        }

        /* 게시글 작성 폼 */
        .add-post-form {
            background-color: #f9f9f9;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
            border: 1px solid #ecf0f1;
        }
        .add-post-form label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        .add-post-form input[type="text"],
        .add-post-form textarea,
        .add-post-form input[type="date"] {
            width: calc(100% - 22px);
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
        }
        .add-post-form textarea {
            resize: vertical;
            min-height: 100px;
        }
        .add-post-form button {
            width: 100%;
            padding: 10px;
            background-color: #27ae60;
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }
        .add-post-form button:hover {
            background-color: #229954;
        }

        /* 게시글 목록 */
        .post-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .post-list li {
            background-color: #fff;
            padding: 20px;
            border: 1px solid #ecf0f1;
            border-radius: 8px;
            margin-bottom: 10px;
            transition: transform 0.2s;
        }
        .post-list li:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(0,0,0,0.1);
        }
        .post-title {
            font-size: 1.2em;
            margin: 0 0 5px 0;
            color: #34495e;
        }
        .post-meta {
            color: #95a5a6;
            font-size: 0.9em;
            margin-bottom: 10px;
        }
        .post-content {
            margin: 0;
            line-height: 1.6;
        }
        .delete-btn {
            float: right;
            text-decoration: none;
            color: #e74c3c;
            font-weight: bold;
        }
        .delete-btn:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>안녕하세요, <%= loggedInUser.getUserName() %>님!</h1>
            <a href="UserController?command=logout" class="logout-btn">로그아웃</a>
        </div>
        
        
        <hr>


        <h3>새로운 일정 작성</h3>
        <div class="add-post-form">
            <form action="PostController?command=add" method="post">
                <label for="title">제목:</label>
                <input type="text" id="title" name="title" required>
                
                <label for="content">내용:</label>
                <textarea id="content" name="content"></textarea>
                
                <label for="postDate">날짜:</label>
                <input type="date" id="postDate" name="postDate" required>
                
                <button type="submit">일정 추가</button>
            </form>
        </div>

        <hr>
        
        <form action="PostController" method="get" class="search-form">
            <input type="hidden" name="command" value="search">
            <input type="text" name="keyword" placeholder="제목 또는 내용을 검색하세요.">
            <button type="submit">검색</button>
        </form>

        <hr>

        <h3>일정 목록</h3>
        <%
            if (posts != null && !posts.isEmpty()) {
        %>
                <ul class="post-list">
                <%
                    for (Post post : posts) {
                %>
                        <li>
                            <a href="PostController?command=delete&postId=<%= post.getPostId() %>" class="delete-btn">[삭제]</a>
                            <p class="post-title"><%= post.getTitle() %></p>
                            <p class="post-meta">날짜: <%= post.getPostDate() %></p>
                            <p class="post-content"><%= post.getContent() %></p>
                        </li>
                <%
                    }
                %>
                </ul>
        <%
            } else {
        %>
                <p>등록된 일정이 없습니다.</p>
        <%
            }
        %>
    </div>
</body>
</html>