
<%@page import="agro.models.JavaFuns"%>
<%@page import="java.util.Vector"%>
<%@page import="java.util.List"%>
<%@ page isELIgnored="false" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page import="java.util.Date"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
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
<div class="container">
  <div class="jumbotron"> 

     
<div class="row">

<div class="col-md-12"> <h2>Current Month Demanded Products</h2>
    
 <table class="table table-bordered ">
 <tr>
  
 <th>Product Name</th>
 <th>Demand</th>
 </tr>
  <%
  JavaFuns jf=new JavaFuns();
  Date dt=new Date();
  int month=dt.getMonth()+1;
  String qr="select userid,prodDesc,sum(purchasedQuan) as purchasedQuan from getPurchasedProd where userid='"+session.getAttribute("userid").toString().trim()+"' and date like '%"+month+"%' group by prodDesc,userid";
  Vector v=jf.getValue(qr, 3);
  for(int i=0;i<v.size();i=i+3)
  {
  %>
		<tr>
		 
		<td><%=v.elementAt(i+1).toString().trim() %></td> 
		<td><%=v.elementAt(i+2).toString().trim() %></td> 
			     
		</tr>
		 <%} %></table>
 </div>
</div>
</div>
<%}
catch(Exception ex)
{
	System.out.println("err="+ex.getMessage());
} %>

</div>
</body>
</html>