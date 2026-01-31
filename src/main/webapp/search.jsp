<%-- 
    Document   : all_recent_book
    Created on : Aug 29, 2025, 10:33:14 PM
    Author     : Admin
--%>

<%@page import="java.util.List"%>
<%@page import="com.entity.BookDtls"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.BookDAOImpl"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>All Recent book</title>
         <%@include file="all_component/allCss.jsp" %>
          <style type="text/css">
            .back-img{
                background-image: url("img/D.png");
                height:70vh;
                width:100%;
                background-repeat:no-repeat;
                background-size: cover;
            }
            
            .card:hover{
                background-color:#fcf7f7;
            }
        </style>
    </head>
    <body>
         <%@include file="all_component/navbar.jsp" %>
         <div class="container-fluid">
             <div class="row p-3">
                 
                     <%  
             String ch=request.getParameter("ch");
            BookDAOImpl dao2=new BookDAOImpl(DBConnect.getConn());
            List<BookDtls> list2=dao2.getBookBySerch(ch);
            for(BookDtls b: list2)
            {
            %>
            
                <div class="col-md-3">
                    <div class="card crd-ho mt-2" style="width:120%">
                        <div class="card-body text-center">
                            <img alt="" src="book/<%=b.getPhotoName()%>" style="width:150px;height:200px"
                                 class="img-thumblin">
                        <p><%=b.getBookName()%></p>  
                        <p><%=b.getAuthor()%></p>
                        <p>
                            
                            <%
                                
                              if(b.getBookCategory().equals("Old"))
                              {%>
                               Categories:<%=b.getBookCategory()%></p>
                               <div class="row">
                           
                             <a href="" class="btn btn-success btn-sm ml-5">View Details</a>
                              <a href="" class="btn btn-danger btn-sm ml-1"><%=b.getPrice()%><i class="fa-solid fa-indian-rupee-sign"></i></a>
                        </div>
                              
                              <%}else{%>

                                Categories:<%=b.getBookCategory()%></p>
                        <div class="row">
                            <a href="" class="btn btn-danger btn-sm ml-1">Add Cart</a>
                             <a href="view_books.jsp?bid=<%=b.getBookId()%>" class="btn btn-success btn-sm ml-1">View Details</a>
                              <a href="" class="btn btn-danger btn-sm "><%=b.getPrice()%><i class="fa-solid fa-indian-rupee-sign"></i></a>
                        </div>
                        
                              <% }
                                %>
                                  
                            
                          
                    </div>
                    </div>
                </div>
            
            <%
                }
            %>
         
               
             </div>
         </div>
    </body>
</html>
