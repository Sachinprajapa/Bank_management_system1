/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.user.servlet;


import com.DAO.BookDAOImpl;
import com.DB.DBConnect;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

/**
 *
 * @author Admin
 */

//@WebServlet("/delete_old_book")
//public class DeleteOldBook extends HttpServlet{
//    
//    
//    @Override
//    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//       
//        try{
//            
//             String em=req.getParameter("em");
//             int id=Integer.parseInt(req.getParameter("id"));
//             BookDAOImpl dao=new BookDAOImpl(DBConnect.getConn());
//             
//             boolean f=dao.oldBookDelete(em, "Old",id);
//              HttpSession session = req.getSession();
//
//            if (f) {
//                session.setAttribute("succMsg", "Old Book Delete Successfully");
//                resp.sendRedirect("old_book.jsp");
//            } else {
//                session.setAttribute("faildMsg", "Something went wrong on server");
//                 resp.sendRedirect("old_book.jsp");
//            }
//        }catch(Exception e){
//            e.printStackTrace();
//        }
//    }
//}


@WebServlet("/delete_old_book")
public class DeleteOldBook extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        try {
            String em = req.getParameter("em");
            String idStr = req.getParameter("id");
            int id = 0;

            if (em == null || em.isEmpty()) {
                session.setAttribute("faildMsg", "Invalid book identifier");
                resp.sendRedirect("old_book.jsp");
                return;
            }

            try {
                id = Integer.parseInt(idStr);
            } catch (NumberFormatException e) {
                session.setAttribute("faildMsg", "Invalid book ID");
                resp.sendRedirect("old_book.jsp");
                return;
            }

            BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
            boolean f = dao.oldBookDelete(em, "Old", id);

            if (f) {
                session.setAttribute("succMsg", "Old Book Deleted Successfully");
            } else {
                session.setAttribute("faildMsg", "Something went wrong on server");
            }

            resp.sendRedirect("old_book.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("faildMsg", "Server error occurred");
            resp.sendRedirect("old_book.jsp");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doGet(req, resp);  // reuse GET logic
    }
}
