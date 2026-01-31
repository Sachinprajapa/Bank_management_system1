///*
// * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
// * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
// */
//package com.user.servlet;
//
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//import java.io.IOException;
//
///**
// *
// * @author Admin
// */
//@WebServlet("/login")
//public class LoginServlet extends HttpServlet{
//    
//    @Override
//     protected void doPost(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//         
//         try{
//             String email=req.getParameter("email");
//             String password=req.getParameter("password");
//             
//             //System.out.println(email+" "+password);
//             
//             if("admin@gmail.com".equals(email) && "admin".equals(password))
//             {
//                 resp.sendRedirect("/admin/home.jsp");
//             }else{
//                 resp.sendRedirect("home.jsp");
//             }
//             
//         }catch(Exception e){
//             e.printStackTrace();
//         }
//     }
//}




//package com.user.servlet;
//
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//import java.io.IOException;
//
//@WebServlet("/login")
//public class LoginServlet extends HttpServlet {
//
//    @Override
//    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//
//        try {
//            String email = req.getParameter("email");
//            String password = req.getParameter("password");
//
//           
//            if ("admin@gmail.com".equals(email) && "admin".equals(password)) {
//                // ✅ admin/home.jsp ke liye sahi path
//                resp.sendRedirect(req.getContextPath() + "/admin/home.jsp");
//            } else {
//                // ✅ normal user home.jsp
//                resp.sendRedirect(req.getContextPath() + "/home.jsp");
//            }
//
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//    }
//}




package com.user.servlet;

import com.DAO.UserDAOImpl;
import com.DB.DBConnect;
import com.entity.User;   // यह import मत भूलना
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            UserDAOImpl dao = new UserDAOImpl(DBConnect.getConn());
            HttpSession session = req.getSession();

            String email = req.getParameter("email");
            String password = req.getParameter("password");

            System.out.println("Email: " + email);
            System.out.println("Password: " + password);

            // ✅ Admin login
            if ("admin@gmail.com".equals(email.trim()) && "admin".equals(password.trim())) {
                User us = new User();
                us.setName("Admin");
                session.setAttribute("userobj", us);
                resp.sendRedirect(req.getContextPath() + "/admin/home.jsp");
            } 
            // ✅ Normal user login
            else {
                User us = dao.login(email, password);

                if (us != null) {
                    session.setAttribute("userobj", us);
                    resp.sendRedirect(req.getContextPath() + "/index.jsp");
                } else {
                    session.setAttribute("faildMsg", "Email & Password Invalid");
                    resp.sendRedirect(req.getContextPath() + "/Login.jsp");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
