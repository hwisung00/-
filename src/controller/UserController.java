package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.UserDAO;
import model.User;

@WebServlet("/UserController")
public class UserController extends HttpServlet {
    private UserDAO userDAO;

    public void init() {
        userDAO = new UserDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String command = request.getParameter("command");
        if ("logout".equals(command)) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate(); // 세션 무효화
            }
            response.sendRedirect("index.jsp"); // 로그아웃 후 초기 페이지로 이동
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String command = request.getParameter("command");

        if ("register".equals(command)) {
            User user = new User();
            user.setUserId(request.getParameter("userId"));
            user.setPassword(request.getParameter("password"));
            user.setUserName(request.getParameter("userName"));
            user.setEmail(request.getParameter("email"));

            if (userDAO.registerUser(user)) {
                response.sendRedirect("login.jsp?msg=success");
            } else {
                response.sendRedirect("register.jsp?msg=fail");
            }
        } else if ("login".equals(command)) {
            String userId = request.getParameter("userId");
            String password = request.getParameter("password");
            
            User user = userDAO.loginUser(userId, password);
            
            if (user != null) {
                HttpSession session = request.getSession();
                session.setAttribute("loggedInUser", user);
                // 로그인 성공 시 PostController로 리다이렉트하여 게시글 목록을 가져옴
                response.sendRedirect("PostController?command=list"); 
            } else {
                response.sendRedirect("login.jsp?msg=fail");
            }
        }
    }
}