/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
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

/**
 *
 * @author Admin
 */
@WebServlet("/update_profile")
public class UpdateProfileServlet extends HttpServlet{
    
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            // Form parameters
            int id=Integer.parseInt(req.getParameter("id"));
            String name = req.getParameter("fname");
            String email = req.getParameter("email");
            String phno = req.getParameter("phno");
            String password = req.getParameter("password");
            
            User us=new User();
            us.setId(id);
            us.setName(name);
            us.setEmail(email);
            us.setPhno(phno);
            
            HttpSession session=req.getSession();
            
            UserDAOImpl dao=new UserDAOImpl(DBConnect.getConn());
            boolean f=dao.checkPassword(id,password);
            if(f){
               boolean f2= dao.updateProfile(us);
                
                if(f2){
                      session.setAttribute("succMsg", "UpdateProfile Successfully..");
                resp.sendRedirect("Edit_profile.jsp");
                }else{
                      session.setAttribute("FailedMsg", "Something wrong  on server..");
                resp.sendRedirect("Edit_profile.jsp");
                }
            }else{
                  session.setAttribute("FailedMsg", "Your password is incorrect..");
                resp.sendRedirect("Edit_profile.jsp");
            }
    
}catch(Exception e){
    e.printStackTrace();
}
    }
}