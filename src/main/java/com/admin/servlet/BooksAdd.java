/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.admin.servlet;


import com.DAO.BookDAOImpl;
import com.DB.DBConnect;
import com.entity.BookDtls;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.File;
import java.io.IOException;

/**
 *
 * @author Admin
 */
@WebServlet("/add_books")
@MultipartConfig
public class BooksAdd extends HttpServlet{
    
//     @Override
//    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
//            throws ServletException, IOException {
//        
//        try{
//            
//                      String bookName=req.getParameter("bname");
//                      String author=req.getParameter("outhor");
//                      String price=req.getParameter("price");
//                      String categories=req.getParameter("categories");
//                      String status=req.getParameter("status");
//                      Part part=req.getPart("bimg") ;
//                      String fileName=part.getSubmittedFileName();    
//                      
//                      
//                      BookDtls b=new BookDtls(bookName,author,price,categories,status,fileName,"admin");
//                      //System.out.println(b);
//                      
//                      BookDAOImpl dao=new BookDAOImpl(DBConnect.getConn());
//                      
//                      
//                      boolean f=dao.addBooks(b);
//                      
//                      HttpSession session=req.getSession();
//                      
//                      if(f)
//                      {
//                         
//                          String path=getServletContext().getRealPath("")+"book";
//                      //System.out.println(path);
//                      File file=new File(path);
//                      part.write(path + File.separator + fileName);
//                          
//                          
//                          session.setAttribute("succMsg","Book Add Sucessfully");
//                          resp.sendRedirect("admin/add_books.jsp");
//                      }else{
//                          session.setAttribute("FailedMsg","Something wrong on server");
//                          resp.sendRedirect("admin/add_books.jsp");
//                      }
//                      
//        }catch(Exception e){
//            e.printStackTrace();
//        }
//        
//    }
    
    
    @Override
protected void doPost(HttpServletRequest req, HttpServletResponse resp)
        throws ServletException, IOException {

    try {
        String bookName = req.getParameter("bname");
        String author = req.getParameter("author");
        String price = req.getParameter("price");
        String categories = req.getParameter("categories");
        String status = req.getParameter("status");
        Part part = req.getPart("bimg");
        String fileName = part.getSubmittedFileName();

        BookDtls b = new BookDtls(bookName, author, price, categories, status, fileName, "admin");

        BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());

        boolean f = dao.addBooks(b);

        HttpSession session = req.getSession();

        if (f) {
            // Correct path with separator and create folder if not exists
            String path = getServletContext().getRealPath("") + File.separator + "book";
            File file = new File(path);
            if (!file.exists()) {
                file.mkdir();
            }

            // Save the uploaded image
            part.write(path + File.separator + fileName);

            session.setAttribute("succMsg", "Book Added Successfully");
            resp.sendRedirect("admin/add_books.jsp");
        } else {
            session.setAttribute("FailedMsg", "Something went wrong on server");
            resp.sendRedirect("admin/add_books.jsp");
        }

    } catch (Exception e) {
        e.printStackTrace();
    }
}


}
