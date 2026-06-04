package Servlet;

import DAO.UserDAO;
import Users.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet(name = "indexServlet", value = "/index")
public class indexServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        UserDAO dao = new UserDAO();
        User user = dao.login(username,password);
        if(user != null)
        {
            req.getSession().setAttribute("user",user);
        }
        else
        {
            resp.sendRedirect("index.jsp");
            return;
        }
        req.setAttribute("list",dao.getAll());
        req.getRequestDispatcher("details.jsp").forward(req,resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        doGet(req,resp);
    }
}
