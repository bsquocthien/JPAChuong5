package Servlet;

import DAO.UserDAO;
import Users.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "userdetailServlet", value = {"/userdetail","/useredit","/userdelete"})
public class userdetailServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        UserDAO dao = new UserDAO();
        int id = Integer.parseInt(req.getParameter("id"));
        User user = dao.findById(id);
        req.setAttribute("user",user);
        req.getRequestDispatcher("userdetail.jsp").forward(req,resp);
    }

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String uri = req.getRequestURI();
        if(uri.contains("/userdetail"))
        {
            UserDAO dao = new UserDAO();
            int id = Integer.parseInt(req.getParameter("id"));
            User user = dao.findById(id);
            req.setAttribute("user",user);
            req.getRequestDispatcher("userdetail.jsp").forward(req,resp);
        } else if (uri.contains("/useredit")) {
            req.getRequestDispatcher("useredit.jsp").forward(req,resp);
            
        } else if (uri.contains("/userdelete")) {
            req.getRequestDispatcher("delete").forward(req,resp);
        }
    }
}
