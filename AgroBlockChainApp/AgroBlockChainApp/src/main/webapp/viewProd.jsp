
<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Supply Chain Management</title>
</head>
<body>
<jsp:include page="Top.jsp"></jsp:include>
<% try{ response.setHeader("Pragma", "No-cache");
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setDateHeader("Expires", -1);
if(session.getAttribute("userid")==null)
{
	response.sendRedirect("home");
}
%>
<div class="container-fluid">
   

       
<div class="row">
 
<div class="col-md-12">
  <div class="col-md-12 mb-4">
    <h2 class="text-center text-dark font-weight-bold">
        <i class="fa-solid fa-box-open text-primary"></i>
        My Registered Products
    </h2>
    <hr>
</div>

   </div>
   <c:forEach var="userdsc" items="${lst}">
<div class="col-md-4 mb-4">

<div class="card shadow-lg border-0 h-100">

    <!-- Product Image -->
    <div style="height:220px;
         background-image: url('Products/${userdsc.getUserid()}/${userdsc.getCoverphoto()}');
         background-size:cover;
         background-position:center;">
    </div>

    <div class="card-body">

        <h5 class="card-title text-primary">
            ${userdsc.getTitle()}
        </h5>

        <p class="text-muted" style="min-height:60px;">
            ${userdsc.getDesc()}
        </p>

        <hr>

        <p>
            <strong>Date:</strong> ${userdsc.getDt()} <br>
            <strong>Time:</strong> ${userdsc.getTm()}
        </p>

        <hr>

        <!-- Price Update -->
        <form method="post" action="ChangePrice" class="mb-3">
            <label><strong>Price / ${userdsc.getUnit()}</strong></label>
            <div class="input-group">
                <input type="number" step="any" required
                       name="price"
                       value="${userdsc.getPrice()}"
                       class="form-control"/>
                <input type="hidden"
                       value="${userdsc.getProdId()}"
                       name="prodId"/>
                <div class="input-group-append">
                    <button type="submit"
                            class="btn btn-success">
                        Update
                    </button>
                </div>
            </div>
        </form>

        <!-- Quantity Update -->
        <form method="post" action="ChangeQuantity">
            <label><strong>Available Stock (${userdsc.getUnit()})</strong></label>
            <div class="input-group">
                <input type="number" step="any" required
                       name="quantity"
                       value="${userdsc.getQuantity()}"
                       class="form-control"/>
                <input type="hidden"
                       value="${userdsc.getProdId()}"
                       name="prodId"/>
                <div class="input-group-append">
                    <button type="submit"
                            class="btn btn-warning text-white">
                        Update
                    </button>
                </div>
            </div>
        </form>

    </div>

</div>
</div>
</c:forEach>

		
		
  

<%
}
catch(Exception ex)
{
	
} 
 %>  
</div>
</div>
 


</div>
</body>
</html>