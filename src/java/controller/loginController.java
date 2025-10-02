/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dal.UserDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.User;

/**
 *
 * @author Admin
 */
@WebServlet(name = "loginController1", urlPatterns = {"/loginController1"})
public class loginController extends HttpServlet {
@Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.checkLogin(username, password);

        if (user != null && user.isIsActive()) {
            HttpSession session = request.getSession();
            session.setAttribute("account", user);

            // Cập nhật last login
            dao.updateLastLogin(user.getUserId());

            // Điều hướng theo role
            int roleId = user.getRole().getRoleID();
            switch (roleId) {
                case 1: // Admin
                    response.sendRedirect(request.getContextPath() + "/admin/adminHome.jsp");
                    break;
                case 2: // Technician
                    response.sendRedirect(request.getContextPath() + "/technician/technicianHome.jsp");
                    break;
                case 3: // Customer
                    response.sendRedirect(request.getContextPath() + "/customer/customerHome.jsp");
                    break;
                case 4: // Accountant
                    response.sendRedirect(request.getContextPath() + "/accountant/accountantHome.jsp");
                    break;
                default:
                    session.invalidate();
                    request.setAttribute("error", "Bạn không có quyền truy cập hệ thống!");
                    request.getRequestDispatcher("/view/login.jsp").forward(request, response);
                    break;
            }

        } else {
            // Sai username hoặc password
            request.setAttribute("error", "Tên đăng nhập hoặc mật khẩu không đúng!");
            request.getRequestDispatcher("/view/login.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Nếu gọi GET -> về lại login.jsp
        request.getRequestDispatcher("/view/login.jsp").forward(request, response);
    }
}
