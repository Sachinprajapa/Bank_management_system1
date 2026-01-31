<%-- 
    Document   : view_books
    Created on : Aug 30, 2025, 11:32:38 AM
    Author     : Admin
--%>

<%@page import="com.entity.BookDtls"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
         <%@include file="all_component/allCss.jsp" %>
    </head>
    <body style="background-color:#f0f1f2">
         <%@include file="all_component/navbar.jsp" %>
         
         <% 
         int bid=Integer.parseInt(request.getParameter("bid"));
         BookDAOImpl dao=new BookDAOImpl(DBConnect.getConn());
         BookDtls b=dao.getBookById(bid);
         %>
         
         <div class="container p-3">
             <div class="row">
                 <div class="col-md-6 text-center p-5 border bg-white">
                     <img src="book/<%=b.getPhotoName()%> " style="height:100px; width:100px"><br>
                     <h4 class="mt-2">Book Name:<span class="text-success"><%=b.getBookName()%></span></h4> 
                      <h4>Author Name : <span class="text-success"><%=b.getAuthor()%></span></h4> 
                       <h4>category : <span class="text-success"><%=b.getBookCategory()%></span></h4> 
                 </div>
                 
                 <div class="col-md-6 text-center p-5 border bg-white">
                     <h2><%=b.getBookName()%></h2>
                     
                     <% 
                     if("Old".equals(b.getBookCategory()))
                      {%>
                      <h5 class="text-primary">Contact to Seller</h5>
                      <h5 class="text-primary"><i class="fa-solid fa-envelope"></i>Email:<%=b.getEmail()%></h5>
                      <%}
                      %>
                     
                     <div class="row ">
                         <div class="col-md-4 text-danger text-center p-2">
                             <i class="fa-solid fa-money-bill-1-wave fa-3x"></i>
                             <p>Cash On Delivery</p>
                         </div>
                         <div class="col-md-4 text-danger text-center p-2">
                              <i class="fa-solid fa-rotate-left fa-3x"></i>
                              <p>Return Available</p>
                         </div>
                         <div class="col-md-4 text-danger text-center p-2">
                              <i class="fa-solid fa-truck fa-3x"></i>
                              <p>Free Shopping</p>
                         </div>
                         
                        
                        
                     </div>
                     
                      <% 
                      if("Old".equals(b.getBookCategory())){
                      %>
                      
                       <div class=" text-center p-3">
                             <a href="index.jsp" class="btn btn-primary"><i class="fa-solid fa-cart-arrow-down"></i>Continue Shopping</a>
                               <a href="" class="btn btn-danger">200<i class="fa-solid fa-indian-rupee-sign"></i></a>
                         </div>
                      <%
                          }else{%>
 
<div>
                         <div class=" text-center p-3">
                             <a href="" class="btn btn-primary"><i class="fa-solid fa-cart-arrow-down"></i>Add Cart </a>
                               <a href="" class="btn btn-danger">200<i class="fa-solid fa-indian-rupee-sign"></i></a>
                         </div>
    
                          <%}
                          %>
                     
                     </div>
                 </div>
             </div>
         </div>
    </body>
</html>
