
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 <%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
       
    </head>
    <body>
        
        <div class="container-fluid p-3">
            <div class="row">
                <div class="col-md-3 text-success">
                    <h3><i class="fas fa-book"></i>BookHive</h3>
                </div>
                <div class="col-md-6">
                    <form class="form-inline my-2 my-lg-0" action="search.jsp" method="post">
                        <input class="form-control mr-sm-2" type="search" placeholder="Search" aria-label="Search" name="ch">
      <button class="btn btn-outline-primary my-2 my-sm-0" type="submit">Search</button>
    </form>
                </div>
                
                <c:if test="${not empty userobj}">
                    
                    
                     <div class="col-md-3">
                         
                         <a href="checkout.jsp" > <i class="fa-solid fa-cart-plus fa-2x "></i></a>
                         
                    <a href="Login.jsp" class="btn btn-success">
                        <i class="fas fa-user-plus"></i>${userobj.name}</a>
                    <a href="./admin/Logout" class="btn btn-primary text-white">Logout</a>
                </div>
                </c:if>
                
                <c:if test="${empty userobj}">
                     <div class="col-md-3">
                    <a href="Login.jsp" class="btn btn-success"</i>Login</a>
                    <a href="Register.jsp" class="btn btn-primary text-white">Register</a>
                </div>
                </c:if>
               
            </div>
        </div>
       <nav class="navbar navbar-expand-lg navbar-dark bg-custom">
  <a class="navbar-brand" href="#"><i class="fa-solid fa-house"></i></a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>

  <div class="collapse navbar-collapse" id="navbarSupportedContent">
    <ul class="navbar-nav mr-auto">
      <li class="nav-item active">
        <a class="nav-link" href="index.jsp">Home <span class="sr-only">(current)</span></a>
      </li>
      <li class="nav-item active">
          <a class="nav-link" href="all_recent_book.jsp"><i class="fas fa-book-open"></i>Recent Book</a>
       
      </li>
      <li class="nav-item active">
        <a class="nav-link" href="all_new_book.jsp"><i class="fas fa-book-open"></i>New Book</a>
      </li>
     
      <li class="nav-item active">
        <a class="nav-link disabled" href="all_old_book.jsp"><i class="fas fa-book-open"></i>Old Book</a>
      </li>
    </ul>
    <form class="form-inline my-2 my-lg-0">
      <a href="setting.jsp" class="btn btn-light my-2 my-sm-0" type="submit">Setting</a>
      <a href="helpline.jsp" class="btn btn-light my-2 my-sm-0 ml-1" type="submit">Contact Us</a>
    </form>
  </div>
</nav>
    </body>
</html>