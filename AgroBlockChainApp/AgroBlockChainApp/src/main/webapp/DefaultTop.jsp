 
<!doctype html>
<%@page import="agro.models.Cart"%>
<html lang="en">
  <head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

    <title> </title>
    <!-- web fonts -->
   <!-- web fonts -->
   <link href="//fonts.googleapis.com/css?family=Poppins:300,400,500,600,700,800,900&display=swap" rel="stylesheet">
   <link href="//fonts.googleapis.com/css?family=Hind&display=swap" rel="stylesheet">
   <!-- //web fonts -->
    <!-- //web fonts -->
    <!-- Template CSS -->
    <link rel="stylesheet" href="assets/css/style-starter.css">
    <style>
/* ====== ADMIN PANEL LAYOUT ====== */
body {
  font-family: 'Poppins', sans-serif;
  background: #f4f6f9;
  overflow-x: hidden;
  margin-top:70px;
}
/* ===== SIDEBAR MODERN LIGHT ===== */

.sidebar {
  position: fixed;
  top: 0;
  left: 0;
  width: 250px;
  height: 100vh;
  background: linear-gradient(180deg,#2e7d32, #C8E6C9  );
 
  padding-top: 20px;
  box-shadow: 4px 0 20px rgba(0,0,0,0.1);
}

.sidebar-header {
  text-align: center;
  color: #fff;
  font-weight: 600;
  margin-bottom: 30px;
  font-size: 20px;
}

.sidebar-menu {
  list-style: none;
  padding: 0;
  margin: 0;
}

.sidebar-menu li {
  margin-bottom: 5px;
}

.sidebar-menu a {
  display: block;
  padding: 12px 20px;
  color: #fff!important;
  text-decoration: none;
  font-weight: 500;
  border-radius: 6px;
  transition: 0.3s;
}

.sidebar-menu a:hover {
  background: rgba(255,255,255,0.2);
  padding-left: 25px;
}

/* Submenu */
.submenu {
  padding-left: 15px;
}

.submenu a {
  font-size: 14px;
  padding: 8px 20px;
  background: rgba(255,255,255,0.1);
  margin-bottom: 3px;
  border-radius: 5px;
}

.submenu a:hover {
  background: rgba(255,255,255,0.25);
}


/* Content Area */
.content-area {
  margin-left: 250px;
  padding: 30px;
}

/* Top Header */
.top-header {
  background: #fff;
  padding: 15px 25px;
  box-shadow: 0 3px 10px rgba(0,0,0,0.08);
  margin-bottom: 20px;
  border-radius: 8px;
}

/* Banner Section */
.dashboard-banner {
  background: url('assets/images/3.jpg') no-repeat center center/cover;
  height: 250px;
  border-radius: 15px;
  position: relative;
  overflow: hidden;
}

.dashboard-banner::after {
  content: "";
  position: absolute;
  inset: 0;
  background: linear-gradient(rgba(27,94,32,0.7), rgba(67,160,71,0.6));
}

.banner-text {
  position: absolute;
  z-index: 2;
  color: #fff;
  top: 50%;
  left: 30px;
  transform: translateY(-50%);
}

.banner-text h2 {
  font-weight: 700;
}
/* Right Side Full Background */
.right-bg-wrapper {
  min-height: calc(100vh - 120px);
  background: url('assets/images/back.jpg') no-repeat center center/cover;
  position: relative;
  padding: 60px 40px;
  border-radius: 15px;
  overflow: hidden;
}

/* Optional dark overlay */
.right-bg-wrapper::before {
  content: "";
  position: absolute;
  inset: 0;
  background: linear-gradient(
      rgba(27, 94, 32, 0.65),
      rgba(76, 175, 80, 0.55)
  );
  backdrop-filter: blur(2px);
}

/* Glass Content Card */
.content-card {
  position: relative;
  z-index: 2;
  background: rgba(255, 255, 255, 0.95);
  padding: 40px;
  border-radius: 15px;
  box-shadow: 0 15px 40px rgba(0, 0, 0, 0.25);
  max-width: 100%;
  margin: auto;
  transition: 0.3s ease;
}

.content-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 20px 50px rgba(0, 0, 0, 0.3);
}
.content-area {
  margin-left: 250px;
  min-height: 100vh;
  padding: 30px;
  position: relative;

  /* Background Image */
  background: url('images/back.png') no-repeat center center/cover;
}

/* Optional Overlay (Recommended for readability) */
.content-area::before {
  content: "";
  position: absolute;
  inset: 0;
  background: linear-gradient(
      rgba(27, 94, 32, 0.65),
      rgba(76, 175, 80, 0.55)
  );
  z-index: 0;
}

/* Make inner content appear above overlay */
.content-area > * {
  position: relative;
  z-index: 1;
}
/* ===== Attractive Cart Style ===== */

.cart-item a {
  background: rgba(255,255,255,0.15);
  border-radius: 8px;
  position: relative;
  font-weight: 600;
}

.cart-item a:hover {
  background: rgba(255,255,255,0.3);
}

/* Cart Badge */
.cart-badge {
  background: #ff5252;
  color: #fff;
  font-size: 12px;
  padding: 4px 8px;
  border-radius: 20px;
  position: absolute;
  right: 15px;
  top: 10px;
  font-weight: 600;
  box-shadow: 0 3px 8px rgba(0,0,0,0.2);
}

/* Animated Brand */
.brand-animated {
  font-weight: 700;
  font-size: 18px;
  background: linear-gradient(90deg, #2e7d32, green,  #C8E6C9);
  background-size: 200% auto;
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  animation: shineText 5s linear infinite;
  line-height: 1.2;
}

.brand-sub {
  display: block;
  font-size: 13px;
  font-weight: 400;
}

/* Shimmer Animation */
@keyframes shineText {
  0% { background-position: 200% center; }
  100% { background-position: -200% center; }
}
</style>
    
  </head>
  <body>

<%
try
{  response.setHeader("Pragma", "No-cache");
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
response.setDateHeader("Expires", -1);
if(session.getAttribute("userid")==null)
{
	response.sendRedirect("home");
}
%>
 <div class="sidebar">

  <div class="sidebar-header">
    <h4>Admin Panel</h4>
  </div>

  <ul class="sidebar-menu">

<li>
  <a href="<%=session.getAttribute("utype")%>">
    <i class="fa fa-home"></i> Home
  </a>
</li>

<% String role = session.getAttribute("utype").toString().trim(); %>

<!-- ================= ADMIN ================= -->
<% if(role.equals("admin")) { %>

<li>
  <a data-toggle="collapse" href="#adminReports">
    <i class="fa fa-file"></i> Reports 
    <i class="fa fa-angle-down float-right"></i>
  </a>
  <div class="collapse submenu" id="adminReports">
    <a href="viewFarmers">Farmers</a>
    <a href="viewDistributors">Distributors</a>
    <a href="viewProcessors">Processors</a>
    <a href="viewRetailer">Retailers</a>
    <a href="viewCustomers">Customers</a>
  </div>
</li>

<li>
  <a href="regProdPer">
    <i class="fa fa-cog"></i> Product Percentage
  </a>
</li>

<% } %>

<!-- ================= FARMER ================= -->
<% if(role.equals("farmer")) { %>

<li><a href="UploadProduct?transid=0"><i class="fa fa-plus"></i> Register Products</a></li>
<li><a href="viewProducts"><i class="fa fa-list"></i> View Products</a></li>
<li><a href="PendingOrders"><i class="fa fa-clock-o"></i> Pending Orders</a></li>
<li><a href="viewProductDemand.jsp"><i class="fa fa-bar-chart"></i> Monthly Demand</a></li>
<li><a href="viewProductDemand2.jsp"><i class="fa fa-line-chart"></i> Product Demand</a></li>
<li>
  <a href="ProcessedOrders">
    <i class="fa fa-check-circle"></i> Processed Orders
  </a>
</li>

<li>
  <a href="PaidOrders">
    <i class="fa fa-money"></i> Paid Orders
  </a>
</li>
<% } %>

<!-- ================= PROCESSOR ================= -->
<% if(role.equals("processor")) { %>

<li><a href="UploadProduct?transid=0"><i class="fa fa-plus"></i> Register Products</a></li>
<li><a href="viewProducts"><i class="fa fa-list"></i> My Products</a></li>
<li><a href="viewFarmers1"><i class="fa fa-users"></i> Farmer Products</a></li>
<li><a href="MyOrders"><i class="fa fa-shopping-cart"></i> My Orders</a></li>
<li><a href="viewProductDemand.jsp"><i class="fa fa-bar-chart"></i> Monthly Demand</a></li>
<li><a href="viewProductDemand2.jsp"><i class="fa fa-line-chart"></i> Product Demand</a></li>
<li>
  <a href="ProcessedOrders">
    <i class="fa fa-check-circle"></i> Processed Orders
  </a>
</li>

<li>
  <a href="PaidOrders">
    <i class="fa fa-money"></i> Paid Orders
  </a>
</li>
<% } %>

<!-- ================= DISTRIBUTOR ================= -->
<% if(role.equals("distributor")) { %>

<li><a href="UploadProduct?transid=0"><i class="fa fa-plus"></i> Register Products</a></li>
<li><a href="viewProducts"><i class="fa fa-list"></i> My Products</a></li>
<li><a href="viewProcessors1"><i class="fa fa-industry"></i> Processor Companies</a></li>
<li><a href="MyOrders"><i class="fa fa-shopping-cart"></i> My Orders</a></li>
<li><a href="viewProductDemand.jsp"><i class="fa fa-bar-chart"></i> Monthly Demand</a></li>
<li><a href="viewProductDemand2.jsp"><i class="fa fa-line-chart"></i> Product Demand</a></li>
<li>
  <a href="ProcessedOrders">
    <i class="fa fa-check-circle"></i> Processed Orders
  </a>
</li>

<li>
  <a href="PaidOrders">
    <i class="fa fa-money"></i> Paid Orders
  </a>
</li>
<% } %>

<!-- ================= RETAILER ================= -->
<% if(role.equals("retailer")) { %>

<li><a href="UploadProduct?transid=0"><i class="fa fa-plus"></i> Register Products</a></li>
<li><a href="viewProducts"><i class="fa fa-list"></i> My Products</a></li>
<li><a href="viewDistributors1"><i class="fa fa-truck"></i> Distributors</a></li>
<li><a href="MyOrders"><i class="fa fa-shopping-cart"></i> My Orders</a></li>
<li><a href="viewProductDemand.jsp"><i class="fa fa-bar-chart"></i> Monthly Demand</a></li>
<li><a href="viewProductDemand2.jsp"><i class="fa fa-line-chart"></i> Product Demand</a></li>
<li>
  <a href="ProcessedOrders">
    <i class="fa fa-check-circle"></i> Processed Orders
  </a>
</li>

<li>
  <a href="PaidOrders">
    <i class="fa fa-money"></i> Paid Orders
  </a>
</li>
<% } %>

<!-- ================= CUSTOMER ================= -->
<% if(role.equals("customer")) { %>

<li><a href="viewFarmers1"><i class="fa fa-leaf"></i> Farmer Products</a></li>
<li><a href="viewRetailer1"><i class="fa fa-store"></i> Retailers</a></li>
<li><a href="MyOrders"><i class="fa fa-shopping-cart"></i> My Orders</a></li>

<% } %>

<!-- COMMON -->
<%if(!(session.getAttribute("utype").toString().trim().equals("farmer") || session.getAttribute("utype").toString().trim().equals("admin")))
                                	{
                                	%>
<%
int totalItems = 0;
Cart cart = new Cart();
totalItems = cart.totalItemsInCart(session.getAttribute("userid").toString().trim());
%>

<li class="cart-item">
  <a href="ShowCart">
    <i class="fa fa-shopping-cart"></i> 
    My Cart
    <span class="cart-badge"><%= totalItems %></span>
  </a>
</li>
<%} %>
<li>
  <a href="ChangePass">
    <i class="fa fa-lock"></i> Change Password
  </a>
</li>

<li>
  <a href="logout">
    <i class="fa fa-sign-out"></i> Logout
  </a>
</li>

</ul>


</div>
 



<!-- //Top Menu 1 -->
<section class="w3l-bootstrap-header">
  <nav class="navbar navbar-expand-lg navbar-light py-lg-2 py-2 fixed-top">
  
    <div class="container-fluid">
     <!-- Animated Brand Title -->
      <a class="navbar-brand brand-animated " href="/home">
        Blockchain-Based Supply Chain Transparency
        <span class="brand-sub">for Agricultural Produce</span>
      </a>
      
      <!-- if logo is image enable this   
    <a class="navbar-brand" href="#index.html">
        <img src="image-path" alt="Your logo" title="Your logo" style="height:35px;" />
    </a> -->
      <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent"
        aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
        <span class="navbar-toggler-icon fa fa-bars"></span>
      </button>
 <div class="collapse navbar-collapse" id="navbarSupportedContent">
        <ul class="navbar-nav mx-auto mt-2">
          <li class="nav-item">
       <a class="nav-link" href="<%=session.getAttribute("utype").toString().trim() %>" >Home</a></li>
								 
								<li class="nav-item"><a class="nav-link" href="ChangePass">Change Password</a></li>
								<li class="nav-item"><a class="nav-link" href="logout">Logout</a></li>
        </ul>
        
      </div>
    </div>
  </nav></section>
  
 <div class="content-area">
   <div class="top-header d-flex justify-content-between">
    <div>
      Logged in as 
      <strong><%=session.getAttribute("username")%></strong>
      (<%=session.getAttribute("utype")%>)
    
    
 
    </div>
 
  </div>

 
   
      <div class="content-card">
          
         
          

    
      
    <script src="https://code.jquery.com/jquery-3.4.1.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.0/dist/umd/popper.min.js"></script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/js/bootstrap.min.js"></script>
    
    <!--// end-smoth-scrolling -->
    <%}catch(Exception ex)
{
    	System.out.println("err="+ex.getMessage());
    	 
}%>
 
  
</body>

</html>
  