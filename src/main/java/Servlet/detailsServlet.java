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

@WebServlet(name = "detailsServlet", value = "/details")
public class detailsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        UserDAO dao = new UserDAO();
        User user = dao.findById(id);
        List<User> list = dao.getAll();
        req.setAttribute("list",list);
        req.setAttribute("user",user);
        req.getRequestDispatcher("details.jsp").forward(req, resp);
    }
}
