package Servlet;

import DAO.UserDAO;
import Users.User;
import jakarta.persistence.NoResultException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet(name = "userdanhgiaServlet", value = "/userdanhgia")
public class userdanhgiaServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        try {
            int id = Integer.parseInt(idParam);
            UserDAO dao = new UserDAO();
            User user = dao.findByIdWithDanhGias(id);

            req.setAttribute("user", user);
            req.setAttribute("listDanhGia", user.getDanhGias());
            req.getRequestDispatcher("listdanhgia.jsp").forward(req, resp);
        } catch (NumberFormatException | NoResultException e) {
            resp.sendRedirect(req.getContextPath() + "/index");
        }
    }

}
