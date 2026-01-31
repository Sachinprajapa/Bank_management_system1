<%-- 
    Document   : cart
    Created on : Sep 13, 2025, 7:07:47 PM
    Author     : Admin
--%>

<%@page import="java.util.List"%>
<%@page import="com.entity.User"%>
<%@page import="com.entity.Cart"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.CartDAOImpl"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Cart Page</title>
    <%@include file="all_component/allCss.jsp" %>
</head>
<body>
        
    <c:if test="${empty userobj}">
        <c:redirect url="Login.jsp"></c:redirect>
    </c:if>
        
    <c:if test="${not empty succMsg}">
        <div class="alert alert-success" role="alert">
  ${succMsg}
</div> 
        <c:remove var="succMsg" scope="session"/>
        
    </c:if>
    
    <c:if test="${not empty faildMsg}">
        <div class="alert alert-danger text-center" role="alert">
  ${faildMsg}
</div>
        <c:remove var="faildMsg" scope="session"/>
        
    </c:if>
    
    <%@include file="all_component/navbar.jsp" %>
    <div class="container">
        <div class="row p-3">
            <!-- Cart Section -->
            <div class="col-md-6">
                <div class="card">
                    <div class="card-body">
                        <h3 class="text-center text-success">Your Selected Items</h3>
                        <table class="table table-striped">
                            <thead>
                                <tr>
                                    <th scope="col">Book Name</th>
                                    <th scope="col">Author</th>
                                    <th scope="col">Price</th>
                                    <th scope="col">Action</th>
                                </tr>
                            </thead>
                         <tbody>
<%
    User u = (User)session.getAttribute("userobj");
    CartDAOImpl dao = new CartDAOImpl(DBConnect.getConn());
    List<Cart> cart = dao.getBookByUser(u.getId());
    double totalPrice = 0.0;

    for(Cart c : cart) {
        totalPrice += c.getPrice();
%>
<tr>
    <th scope="row"><%=c.getBookName()%></th>
    <td><%=c.getAuthor()%></td>
    <td><%=c.getPrice()%></td>
    <td>
        <a href="remove_book?bid=<%=c.getBid()%>&uid=<%=c.getUserId() %>&cid=<%=c.getCid()%>"
          
           class="btn btn-sm btn-danger">Remove</a>
        
    </td>
</tr>
<% } %>

<!-- Total Row -->
<tr>
    <td><b>Total Price</b></td>
    <td></td>
    <td></td>
    <td><b><%=totalPrice%></b></td>
</tr>
</tbody>



                        </table>
                    </div>
                </div>
            </div>
                 
            <!-- Order Section -->
            <div class="col-md-6">
                <div class="card">
                    <div class="card-body">
                        <h3 class="text-center text-success">Your Details for Order</h3> 
                        <form action="order" method="post">
                            <input type="hidden" value="${userobj.id}" name="id">
                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label>Name</label>
                                    <input type="text" class="form-control" id="name"  name="username" value="${userobj.name}" required>
                                </div>
                                <div class="form-group col-md-6">
                                    <label>Email</label>
                                    <input type="email" class="form-control" id="email" name="email" value="${userobj.email}" required>
                                </div>
                            </div>
                               
                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label>Phone Number</label>
                                    <input type="number" class="form-control" id="phone" name="phno" value="${userobj.phno}" required >
                                </div>
                                <div class="form-group col-md-6">
                                    <label>Address</label>
                                    <input type="text" class="form-control" id="address" name="address" required>
                                </div>
                            </div>
                               
                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label>Landmark</label>
                                    <input type="text" class="form-control" id="landmark" name="landmark" required>
                                </div>
                                <div class="form-group col-md-6">
                                    <label>City</label>
                                    <input type="text" class="form-control" id="city"name="city" required>
                                </div>
                            </div>
                               
                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label>State</label>
                                    <input type="text" class="form-control" id="state" name="state" required>
                                </div>
                                <div class="form-group col-md-6">
                                    <label>Pin code</label>
                                    <input type="text" class="form-control" id="pincode" name="pincode" required>
                                </div>
                            </div>
                               
                            <div class="form-group"> 
                                <label>Payment Mode</label>
                                <select class="form-control" name="payment" required>
                                    <option value="noselect">--Select--</option>
                                    <option value="COD">Cash On Delivery</option>
                                </select>
                            </div>
                               
                            <div class="text-center" required>
                                <button class="btn btn-warning" required>Order Now</button>
                                <a href="index.jsp" class="btn btn-success">Continue Shopping</a>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
