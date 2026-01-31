<%-- 
    Document   : all_books
    Created on : Aug 27, 2025, 6:00:54 PM
    Author     : Admin


<%@page import="com.entity.BookDtls"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
  <%@include file="allCss.jsp" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin: All_books</title>
    </head>
    <body>
          <%@include file="navbar.jsp" %>
        <h3 class="text-center">Hello Admin</h3>
        
        <table class="table table-striped table-dark">
  <thead>
    <tr class="bg-primary">
        <th scope="col">ID</th>
      <th scope="col">Book Name</th>
      <th scope="col">Author</th>
      <th scope="col">Price</th>
       <th scope="col">Categories</th>
        <th scope="col">Status</th>
         <th scope="col">Action</th>
    </tr>
  </thead>
  <tbody>
      
      <% 
      BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
      List<BookDtls>list=dao.getAllBooks();
      for(BookDtls b : list){
      %>
      
      <tr>
      <td><%=b.getBookId()%></td>
      <td><img src="../book/<%=b.getPhotoName()%>"
      Style="width:50px; height:50px;"></td>
      <td><%=b.getBookName()%></td>
      <td><%=b.getAuthor()%></td>
       <td><%=b.getPrice()%></td>
      <td><%=b.getBookCategory()%></td>
       <td><%=b.getStatus()%></td>
      <td>
          <a href="#" class="btn btn-sm btn-primary">Edit</a>
          <a href="#" class="btn btn-sm btn-danger">Edit</a>
      </td>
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
--%>


<%-- 
    Document   : all_books
    Created on : Aug 27, 2025, 6:00:54 PM
    Author     : Admin
--%>

<%-- 
    Document   : all_books
    Created on : Aug 27, 2025, 6:00:54 PM
    Author     : Admin


<%@page import="com.entity.BookDtls"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="allCss.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 <%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Admin: All Books</title>
</head>
<body>
    <%@include file="navbar.jsp" %>
    <h3 class="text-center">Hello Admin</h3>
    
      <c:if test="${not empty succMsg}">
                                 <h5 class="text-center text-success">${succMsg}</h5>
                                 <c:remove var="succMsg" scope="session"/>
                             </c:if>
                                 
                                  <c:if test="${not empty FailedMsg}">
                                 <h5 class="text-center text-danger">${FailedMsg}</h5>
                                 <c:remove var="FailedMsg" scope="session"/>
                             </c:if>
    
    <table class="table table-striped table-dark">
        <thead>
            <tr class="bg-primary">
                <th scope="col">ID</th>
                <th scope="col">Image</th>
                <th scope="col">Book Name</th>
                <th scope="col">Author</th>
                <th scope="col">Price</th>
                <th scope="col">Categories</th>
                <th scope="col">Status</th>
                <th scope="col">Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
                List<BookDtls> list = dao.getAllBooks();
                for(BookDtls b : list){
            %>
            <tr>
                <td><%= b.getBookId() %></td>
                <td><img src="../book/<%=b.getPhotoName()%>"
                         style="width:80px; height:80px;"></td>
                
               <td><%= b.getBookName() %></td>
                <td><%= b.getAuthor() %></td>
                <td><%= b.getPrice() %></td>
                <td><%= b.getBookCategory() %></td>
                <td><%= b.getStatus() %></td>
                <td>
                    <a href="edit_book.jsp?id=<%= b.getBookId() %>" class="btn btn-sm btn-primary">Edit</a>
                    <a href="/admin/delete?id=<%= b.getBookId() %>" class="btn btn-sm btn-danger">Delete</a>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
    
    <div style="margin-top: 100px;">
        <%@include file="footer.jsp" %>
    </div>
</body>
</html>
--%>

<%@page import="com.entity.BookDtls"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@include file="allCss.jsp" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Admin: All Books</title>
</head>
<body>
    <%@include file="navbar.jsp" %>
    
     <c:if test="${empty userobj}">
             <c:redirect url="../Login.jsp"/>
         </c:if>
    
    <h3 class="text-center">Hello Admin</h3>
    
    <!-- Success Message -->
    <c:if test="${not empty succMsg}">
        <h5 class="text-center text-success">${succMsg}</h5>
        <c:remove var="succMsg" scope="session"/>
    </c:if>

    <!-- Failed Message -->
    <c:if test="${not empty FailedMsg}">
        <h5 class="text-center text-danger">${FailedMsg}</h5>
        <c:remove var="FailedMsg" scope="session"/>
    </c:if>
    
    <table class="table table-striped table-dark">
        <thead>
            <tr class="bg-primary">
                <th scope="col">ID</th>
                <th scope="col">Image</th>
                <th scope="col">Book Name</th>
                <th scope="col">Author</th>
                <th scope="col">Price</th>
                <th scope="col">Categories</th>
                <th scope="col">Status</th>
                <th scope="col">Action</th>
            </tr>
        </thead>
        <tbody>
            <%
                BookDAOImpl dao = new BookDAOImpl(DBConnect.getConn());
                List<BookDtls> list = dao.getAllBooks();
                for(BookDtls b : list){
            %>
            <tr>
                <td><%= b.getBookId() %></td>
                <td><img src="../book/<%=b.getPhotoName()%>" style="width:80px; height:80px;"></td>
                <td><%= b.getBookName() %></td>
                <td><%= b.getAuthor() %></td>
                <td><%= b.getPrice() %></td>
                <td><%= b.getBookCategory() %></td>
                <td><%= b.getStatus() %></td>
                <td>
                    <!-- Edit Page (make sure filename सही हो e.g. edit_books.jsp) -->
                    <a href="edit_books.jsp?id=<%= b.getBookId() %>" class="btn btn-sm btn-primary">Edit</a>
                    
                    <!-- Delete Servlet mapping (web.xml या annotation में check करो) -->
                    <a href="deleteBook?id=<%= b.getBookId() %>" class="btn btn-sm btn-danger"
                       onclick="return confirm('Are you sure you want to delete this book?');">Delete</a>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
    
    <div style="margin-top: 100px;">
        <%@include file="footer.jsp" %>
    </div>
</body>
</html>
