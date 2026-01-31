<%-- 
    Document   : sell_book.jsp
    Created on : Sep 25, 2025, 12:28:01 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 <%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Sell Book</title>
         <%@include file="all_component/allCss.jsp" %>
    </head>
    <body style="background-color:#f7f7f7;">
        
        <c:if test="${empty userobj}">
            <c:redirect url="Login.jsp"/>
        </c:if>
         <%@include file="all_component/navbar.jsp" %>
         
         <div class="container">
             <div class="row">
                 <div class="col-md-4 offset-md-4">
                     <div class="card">
                         <div class="card-body">
                             <h3 class="text-center text-primary p1">Sell Book</h3>
                              <c:if test="${not empty succMsg}">
                                 <p class="text-center text-success">${succMsg}</p>
                                 <c:remove var="succMsg" scope="session"/>
                             </c:if>
                                 
                                  <c:if test="${not empty FailedMsg}">
                                 <p class="text-center text-danger">${FailedMsg}</p>
                                 <c:remove var="FailedMsg" scope="session"/>
                             </c:if>
<form action="add_old_book" method="post" enctype="multipart/form-data">
    <input type="hidden" value="${userobj.email}" name="user">

    <div class="form-group">
        <label>Book Name</label>
        <input type="text" class="form-control" name="bname" required>
    </div>

    <div class="form-group">
        <label>Author Name</label>
        <input type="text" class="form-control" name="outhor" required>
    </div>

    <div class="form-group">
        <label>Price</label>
        <input type="number" class="form-control" name="price" required>
    </div>

    <div class="form-group">
        <label>Upload Photo</label>
        <input type="file" class="form-control-file" name="bimg" required>
    </div>

    <button type="submit" class="btn btn-primary">Add</button>
</form>

                         </div>
                     </div>
                 </div>
             </div>
         </div>
    </body>
</html>
