///*
// * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
// * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
// */
//package com.admin.servlet;
//
//import com.DAO.BookDAOImpl;
//import com.DB.DBConnect;
//import jakarta.servlet.ServletException;
//import jakarta.servlet.annotation.WebServlet;
//import jakarta.servlet.http.HttpServlet;
//import jakarta.servlet.http.HttpServletRequest;
//import jakarta.servlet.http.HttpServletResponse;
//import jakarta.servlet.http.HttpSession;
//import java.io.IOException;
//
///**
// *
// * @author Admin
// */
//@WebServlet("/delete")
//public class BooksDeleteServlet extends HttpServlet{
//    
//    
//      @Override
//    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//        
//        try{
//            int id=Integer.parseInt(req.getParameter("id"));
//            BookDAOImpl dao=new BookDAOImpl(DBConnect.getConn());
//            boolean f=dao.deleteBooks(id);
//            
//            HttpSession session =req.getSession();
//                      if(f){
//                          session.setAttribute("succMsg","Book Delete Successfully");
//                          resp.sendRedirect("admin/all_books.jsp");
//                      }else{
//                           session.setAttribute("faildMsg","Somethind wrong on server");
//                          resp.sendRedirect("admin/all_books.jsp");
//                      }
//        }
//        
//        catch(Exception e){
//            e.printStackTrace();
//        }
//    }
//}



package com.admin.servlet;

import com.DAO.BookDAOImpl;
import com.DB.DBConnect;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/admin/deleteBook")
public class BooksDeleteServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        // GET को भी POST की तरह handle करना
        doPost(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int id = Integer.parseInt(req.getParameter("id"));
            BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
            boolean f = dao.deleteBooks(id);

            HttpSession session = req.getSession();
            if (f) {
                session.setAttribute("succMsg", "Book Deleted Successfully");
            } else {
                session.setAttribute("faildMsg", "Something went wrong on server");
            }
            resp.sendRedirect(req.getContextPath() + "/admin/all_books.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}

