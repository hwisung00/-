package controller;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.PostDAO;
import model.Post;

@WebServlet("/PostController")
public class PostController extends HttpServlet {
    private PostDAO postDAO;

    public void init() {
        postDAO = new PostDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String command = request.getParameter("command");
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        List<Post> posts = null;
        if ("list".equals(command) || command == null) {
            posts = postDAO.getPosts();
            
        } else if ("delete".equals(command)) {
            int postId = Integer.parseInt(request.getParameter("postId"));
            postDAO.deletePost(postId);
            response.sendRedirect("PostController?command=list");
            return;
            
        } else if ("search".equals(command)) {
            String keyword = request.getParameter("keyword");
            if (keyword != null && !keyword.trim().isEmpty()) {
                posts = postDAO.searchPosts(keyword);
            } else {
                posts = postDAO.getPosts(); // 키워드가 없으면 전체 목록 조회
            }
        }
        
        request.setAttribute("posts", posts);
        request.getRequestDispatcher("main.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String command = request.getParameter("command");
        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        if ("add".equals(command)) {
            String title = request.getParameter("title");
            String content = request.getParameter("content");
            String postDateStr = request.getParameter("postDate");
            
            try {
                Date postDate = new SimpleDateFormat("yyyy-MM-dd").parse(postDateStr);
                Post post = new Post();
                post.setTitle(title);
                post.setContent(content);
                post.setPostDate(postDate);

                postDAO.addPost(post);
            } catch (Exception e) {
                e.printStackTrace();
            }
            response.sendRedirect("PostController?command=list");
        }
    }
}