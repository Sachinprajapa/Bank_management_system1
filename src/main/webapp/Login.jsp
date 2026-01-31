<%-- 
    Document   : Login
    Created on : Aug 25, 2025, 7:17:09 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 <%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>E-book Login</title>
         <%@include file="all_component/allCss.jsp" %>
    </head>
    <body style="background-color:#f0f1f2;">
        <%@include file="all_component/navbar.jsp" %>
        
        <div class="container p-2">
            <div class="row">
                <div class="col-md-4 offset-md-4">
                    <div class="card">
                        <div class="card-body">
                             <h3 class="text-center">Login Page</h3>
<!--                             <form action="login" method="post">
  <div class="form-group">
    <label for="exampleInputEmail1">Email address</label>
    <input type="email" class="form-control" id="exampleInputEmail1" aria-describedby="emailHelp" required="required" name="email">
  
  </div>
  <div class="form-group">
    <label for="exampleInputPassword1">Password</label>
    <input type="password" class="form-control" id="exampleInputPassword1"required="required" name="password">
  </div>
 
                                <div class="text-center">
                                     <button type="submit" class="btn btn-primary">Login</button>
                                     <a href="Register.jsp">Create Account</a>
                                </div>
 
</form>-->

<c:if test="${not empty failedMsg}">
    <h5 class="text-center text-danger">${failedMsg}</h5>
    <c:remove var="failedMsg" scope="session"/>
</c:if>
    
    <c:if test="${not empty succMsg}">
    <h5 class="text-center text-success">${succMsg}</h5>
    <c:remove var="succMsg" scope="session"/>
</c:if>
    
   
      
<form action="${pageContext.request.contextPath}/login" method="post">
  <div class="form-group">
    <label for="email">Email address</label>
    <input type="email" class="form-control" id="email" name="email" required />
  </div>

  <div class="form-group">
    <label for="password">Password</label>
    <input type="password" class="form-control" id="password" name="password" required />
  </div>

  <div class="text-center">
    <button type="submit" class="btn btn-primary">Login</button>
    <a href="Register.jsp">Create Account</a>
  </div>
</form>

                        </div>
                </div>
            </div>
        </div>
    </body>
</html>
