<%-- 
    Document   : order_success
    Created on : Sep 29, 2025, 11:40:49 AM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Order Success</title>
              <%@include file="all_component/allCss.jsp" %>
    </head>
    <body>
         <%@include file="all_component/navbar.jsp" %>
         <div class="container text-center mt-3">
             <i class="fas fa-check-circle fa-5x text-success">
                 
             </i>
             <h1>Thank You</h1>
             <h2>Your Order Successfully </h2>
             <h5>With in 7 Days Product Will be Delivered In Your Adress</h5>
             <a href="index.jsp" class="btn btn btn-primary mt-3">Home</a>
             <a href="order.jsp" class="btn btn-danger mt-3">View Order</a>
         </div>
    </body>
</html>
