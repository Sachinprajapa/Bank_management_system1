<%-- 
    Document   : setting.jsp
    Created on : Sep 25, 2025, 11:40:28 AM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 <%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
                <%@include file="all_component/allCss.jsp" %>
        <title>JSP Page</title>
        <style type="text/css">
            a{
                text-decoration:none;
                color:black;
                
            }
            a:hover{
                text-decoration: none;
            }
        </style>
    </head>
    <body style="background-color:#f7f7f7;">
        <c:if test="${empty userobj}">
            <c:redirect url="Login.jsp"/>
        </c:if>
        <%@include file="all_component/navbar.jsp" %>
        <div class="container">
            
                <h1 class="text-center">Hello,${userobj.name}</h1> 
          
           
             <div class="row p-5">
                 <div class="col-md-6">
                     <a href="sell_book.jsp">
                         <div class="card">
                             <div class="card-body text-center">
                                 <div class="text-primary">
                                      <i class="fas fa-book-open fa-3x"></i>

                                     </div>
                                 <h3> <a href="sell_book.jsp">Sell Old Book</a></h3>
                                 
                             </div>
                         </div>
                     </a>
                 </div>
                 
                  <div class="col-md-4">
                     <a href="old_book.jsp">
                         <div class="card">
                             <div class="card-body text-center">
                                 <div class="text-primary">
                                      <i class="fas fa-book-open fa-3x"></i>

                                     </div>
                                 <h3>  Old Book</a></h3>
                                 
                             </div>
                         </div>
                     </a>
                 </div>
                 
                     <div class="col-md-6">
                     <a href="Edit_profile.jsp">
                         <div class="card">
                             <div class="card-body text-center">
                                 <div class="text-primary">
                                      
                                       <i class="fa-solid fa-id-card fa-3x"></i>
                                     </div>
                                 <h3>Edit profile</h3>
                                 
                             </div>
                         </div>
                     </a>
             </div>
                 
                  
                 
                   <div class="col-md-6 mt-3">
                     <a href="order.jsp">
                         <div class="card">
                             <div class="card-body text-center">
                                 <div class="text-danger">
                                     
                                     <i class="fa-solid fa-box-open fa-3x"></i>
                                     </div>
                                 <h3>My Order</h3>
                                 <p>Track Your Order</p>
                                 
                             </div>
                         </div>
                     </a>
             </div>
                 
                 <div class="col-md-6 mt-3">
                     <a href="helpline.jsp">
                         <div class="card">
                             <div class="card-body text-center">
                                 <div class="text-primary">
                                     <i class="fa-solid fa-user fa-3x"></i>
                                     
                                     </div>
                                 <h3>Help Center</h3>
                                 <p>24*7 Service</p>
                                 
                             </div>
                         </div>
                     </a>
             </div>
        </div>
        </div>
       <%@include file="all_component/footer.jsp" %>
    </body>
</html>
