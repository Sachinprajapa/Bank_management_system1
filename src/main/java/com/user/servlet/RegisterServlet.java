



package com.user.servlet;

import com.DAO.UserDAOImpl;
import com.DB.DBConnect;
import com.entity.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            // Form parameters
            String name = req.getParameter("fname");
            String email = req.getParameter("email");
            String phno = req.getParameter("phno");
            String password = req.getParameter("password");
            String check = req.getParameter("check");  // checkbox (terms & conditions)

            HttpSession session = req.getSession();

            if (check != null) {  // agar checkbox checked hai
                User us = new User();
                us.setName(name);
                us.setEmail(email);
                us.setPhno(phno);
                us.setPassword(password);

                UserDAOImpl dao = new UserDAOImpl(DBConnect.getConn());
                boolean f = dao.userRegister(us);

                if (f) {
                    session.setAttribute("succMsg", "Registration Successfully..");
                } else {
                    session.setAttribute("FailedMsg", "Something went wrong on server..");
                }
                resp.sendRedirect("Register.jsp");

            } else {
                // agar checkbox tick nahi hai
                session.setAttribute("FailedMsg", "Please accept terms & conditions..");
                resp.sendRedirect("Register.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("FailedMsg", "Internal Server Error: " + e.getMessage());
            resp.sendRedirect("Register.jsp");
        }
    }
}
