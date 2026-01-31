<%-- 
    Document   : add_books
    Created on : Aug 27, 2025, 5:54:33 PM
    Author     : Admin
--%>

<%@page import="com.entity.BookDtls"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 <%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin: Add Books</title>
         <%@include file="allCss.jsp" %>
    </head>
    <body style="background-color: #f0f1f2">
         <%@include file="navbar.jsp" %>
        
         <div class="container">
             <div class="row">
                 <div class="col-md-4 offset-md-4">
                     <div class="card">
                         <div class="card-body">
                             
                             <h4 class="text-center">Edit Book</h4>
                           
                             
                                 
                                <% 
                                int id=Integer.parseInt(request.getParameter("id"));
                                BookDAOImpl dao=new BookDAOImpl(DBConnect.getConn());
                                BookDtls b=dao.getBookById(id);
                                %> 
                                 
                             <form action="../edit_books" method="post" >
                                 <input type="hidden" name="id" value="<%=b.getBookId()%>">
                                     
                                 <div class="form-group">
    <label for="exampleInputEmail1">Book Name</label>
    <input type="bname" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" name="bname" value="<%=b.getBookName()%>">
   
  </div>
  <div class="form-group">
    <label for="exampleInputEmail1">Author Name</label>
    <input type="outhor" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" name="aouthor" value="<%=b.getAuthor()%>">
    
  </div>
  <div class="form-group">
    <label for="exampleInputPassword1">Price</label>
    <input type="number" class="form-control" id="exampleInputPassword1" name="price" value="<%=b.getPrice()%>">
  </div>
      
                                 
   <div class="form-group">
    <label for="exampleInputPassword1">Book Status</label>
    <select id="inputState" name="status" class="form-control">
        <% 
        if("Active".equals(b.getStatus())){
        %>
         <option value="New">Active</option>
         
         <%
            }else{
          %>
        <option value="New">Inactive</option>
         <%
           }
        %>
       
       
    </select>
   
  </div>                       
  <button type="submit" class="btn btn-primary">Update</button>
</form>
                         </div>
                     </div>
                 </div>
             </div>
         </div>
         <div style="margin-top: 100px;">
              <%@include file="footer.jsp" %>
         </div>
        
    </body>
</html>
