<%-- 
    Document   : user_address.jsp
    Created on : Sep 25, 2025, 12:48:56 PM
    Author     : Admin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Address</title>
         <%@include file="all_component/allCss.jsp" %>
    </head>
    <body style="background-color:#f7f7f7;">
        <%@include file="all_component/navbar.jsp" %>
        <div class="container">
            <div class="row">
                <div class="col-md-4 offset-md-4">
                    <div class="card">
                        <div class="card-body">
                                <h3 class="text-center text-success p1">Add Address</h3> 
                            <form action="">
                                  <div class="form-row">
                                
                                <div class="form-group col-md-6">
                                    <label>Address</label>
                                    <input type="text" class="form-control" id="address" >
                                </div>
                           
                               <div class="form-group col-md-6">
                                    <label>Landmark</label>
                                    <input type="text" class="form-control" id="address" >
                                </div>
                                
                            <div class="form-row">
                                <div class="form-group col-md-6">
                                    <label>City</label>
                                    <input type="text" class="form-control" id="landmark">
                                </div>
                                <div class="form-group col-md-6">
                                    <label>State</label>
                                    <input type="text" class="form-control" id="city">
                                </div>
                                 <div class="form-group col-md-6">
                                    <label>Zip</label>
                                    <input type="text" class="form-control" id="city">
                                </div>
                             
                            </div>
                                      <div class="text-center">
                                           <button  class="btn btn-warning ">Add Adress</button>
                                      </div>
                                     
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>
