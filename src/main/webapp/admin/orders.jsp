<%-- 
    Document   : orders
    Created on : Aug 27, 2025, 6:02:45 PM
    Author     : Admin
--%>

<%@page import="com.entity.Book_Order"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookOrderImpl"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false"%>
<%-- 
    Document   : all_books
    Created on : Aug 27, 2025, 6:00:54 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
  <%@include file="allCss.jsp" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin: All Orders</title>
    </head>
    <body>
         <c:if test="${empty userobj}">
             <c:redirect url="../Login.jsp"/>
         </c:if>
        
        
          <%@include file="navbar.jsp" %>
        <h3 class="text-center">Hello Admin</h3>
        
        <table class="table table-striped table-dark">
  <thead>
    <tr class="bg-primary">
        <th scope="col">Order Id</th>
      <th scope="col">Name</th>
      <th scope="col">Email</th>
      <th scope="col">Address</th>
       <th scope="col">Ph NO</th>
        <th scope="col">Book Name</th>
         <th scope="col">Author</th>
         <th scope="col">Price</th>
         <th scope="col">Payment type</th>
    </tr>
  </thead>
  <tbody>
      
      <%
          BookOrderImpl dao=new BookOrderImpl(DBConnect.getConn());
          List<Book_Order>blist=dao.getAllOrder();
          for(Book_Order b:blist)
          {%>
          <tr>
      <th scope="row"><%=b.getOrderId()%></th>
      <td><%=b.getUserName()%></td>
      <td><%=b.getEmail()%></td>
      <td><%=b.getAddress()%></td>
       <td><%=b.getPhno()%></td>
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
        <div style="margin-top: 100px;">
              <%@include file="footer.jsp" %>
         </div>
        
    </body>
</html>
