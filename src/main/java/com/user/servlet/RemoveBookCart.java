package com.user.servlet;

import com.DAO.CartDAOImpl;
import com.DB.DBConnect;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/remove_book")
public class RemoveBookCart extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
       

        try {
            int bid = Integer.parseInt(req.getParameter("bid"));
             int uid=Integer.parseInt(req.getParameter("uid"));
              int cid=Integer.parseInt(req.getParameter("cid"));
            CartDAOImpl dao = new CartDAOImpl(DBConnect.getConn());
           
            boolean f = dao.deleteBook(bid,uid,cid);

            HttpSession session = req.getSession();

            if (f) {
                session.setAttribute("succMsg", "Book Removed from cart");
                resp.sendRedirect("checkout.jsp");
            } else {
                session.setAttribute("faildMsg", "Something went wrong on server");
                
            }
           

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
