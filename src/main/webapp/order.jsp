<%-- 
    Document   : order.jsp
    Created on : Sep 25, 2025, 1:07:13 PM
    Author     : Admin


<%@page import="com.entity.Book_Order"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookOrderImpl"%>
<%@page import="com.entity.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
         <%@include file="all_component/allCss.jsp" %>
    </head>
    <body style="background-color:#f7f7f7;">
        
       
        <%@include file="all_component/navbar.jsp" %>
        <div class="container">
            <h3 class="text-center text-primary p-2">Your Order</h3>
           <table class="table table-striped mt-2">
               <thead class="bg-primary text-white">
    <tr >
      <th scope="col">Order Id</th>
      <th scope="col">Name</th>
      <th scope="col">Book Name</th>
      <th scope="col">Author</th>
       <th scope="col">Price</th>
      <th scope="col">Payment Type</th>
    </tr>
  </thead>
  <tbody class="bg-warning text-white">
      
      <% 
        User u=(User)session.getAttribute("userobj");
        BookOrderImpl dao=new BookOrderImpl(DBConnect.getConn());
        List<Book_Order> blist=dao.getBook(u.getEmail());
        for(Book_Order b:blist){
         %>
         <tr >
      <th scope="row"><%=b.getOrderId()%></th>
      <td><%=b.getUserName()%></td>
      <td><%=b.getBookName()%></td>
      <td><%=b.getAuthor()%></td>
       <td><%=b.getPrice()%></td>
      <td><%=b.getPaymentType()%></td>
      
    </tr>
    <%
          }
      %>
      
   
  </tbody>
</table>
        </div>
    </body>
</html>
--%>

<%@page import="com.entity.Book_Order"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookOrderImpl"%>
<%@page import="com.entity.User"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Your Orders</title>
         <%@include file="all_component/allCss.jsp" %>
    </head>
    <body style="background-color:#f7f7f7;">
        <%@include file="all_component/navbar.jsp" %>
        <div class="container">
            <h3 class="text-center text-primary p-2">Your Orders</h3>
           <table class="table table-striped mt-2">
               <thead class="bg-primary text-white">
                    <tr>
                      <th scope="col">Order Id</th>
                      <th scope="col">Name</th>
                      <th scope="col">Book Name</th>
                      <th scope="col">Author</th>
                      <th scope="col">Price</th>
                      <th scope="col">Payment Type</th>
                    </tr>
               </thead>
               <tbody class="bg-warning text-dark">
                  <%
                    User u=(User)session.getAttribute("userobj");
                    BookOrderImpl dao=new BookOrderImpl(DBConnect.getConn());
                    List<Book_Order> blist=dao.getBook(u.getEmail());
                    for(Book_Order b:blist){
                  %>
                     <tr>
                      <td><%=b.getOrderId()%></td>
                      <td><%=b.getUserName()%></td>
                      <td><%=b.getBookName()%></td>
                      <td><%=b.getAuthor()%></td>
                      <td><%=b.getPrice()%></td>
                      <td><%=b.getPaymentType()%></td>
                    </tr>
                  <%
                    }
                  %>
               </tbody>
           </table>
        </div>
    </body>
</html>
