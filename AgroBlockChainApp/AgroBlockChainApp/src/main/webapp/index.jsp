 
 
<!doctype html>
<%@page import="agro.models.States"%>
<%@page import="java.util.List"%>
<%@page import="agro.models.GetStateNCities"%>
<html lang="en">
  <head>
    <!-- Required meta tags -->
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">

    <title>Agri-Supply Chain Management System</title>
    <!-- web fonts -->
   <!-- web fonts -->
   <link href="//fonts.googleapis.com/css?family=Poppins:300,400,500,600,700,800,900&display=swap" rel="stylesheet">
   <link href="//fonts.googleapis.com/css?family=Hind&display=swap" rel="stylesheet">
   <!-- //web fonts -->
    <!-- //web fonts -->
    <!-- Template CSS -->
    <link rel="stylesheet" href="assets/css/style-starter.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    
    <style>
/* Modern Green Gradient Theme */
:root{
  --primary-green:#2e7d32;
  --light-green:#66bb6a;
  --gradient-green: linear-gradient(135deg,#2e7d32,#66bb6a);
}

.hero-section{
  background: var(--gradient-green);
  color:#fff;
  padding:120px 0;
}

.section-title{
  font-weight:700;
  color:var(--primary-green);
}

.feature-card{
  border:none;
  border-radius:15px;
  transition:0.3s;
  box-shadow:0 5px 20px rgba(0,0,0,0.08);
}

.feature-card:hover{
  transform:translateY(-10px);
}

.icon-circle{
  width:70px;
  height:70px;
  background:var(--gradient-green);
  border-radius:50%;
  display:flex;
  align-items:center;
  justify-content:center;
  color:#fff;
  font-size:28px;
  margin:0 auto 15px;
}

.service-box{
  background:#f8f9fa;
  border-radius:15px;
  padding:30px;
  transition:0.3s;
}

.service-box:hover{
  background:var(--gradient-green);
  color:#fff;
}
/* Animated Gradient Background */
.top-animated {
  background: linear-gradient(-45deg, #1b5e20, cyan, #43a047, #66bb6a);
  background-size: 400% 400%;
  animation: gradientMove 8s ease infinite;
  color: #fff;
  font-weight: 500;
  overflow: hidden;
}

/* Gradient Animation */
@keyframes gradientMove {
  0% {background-position: 0% 50%;}
  50% {background-position: 100% 50%;}
  100% {background-position: 0% 50%;}
}

/* Scrolling Text Animation */
.scroll-text {
  white-space: nowrap;
  display: inline-block;
  animation: scrollLeft 12s linear infinite;
}

/* Text Slide Animation */
@keyframes scrollLeft {
  0% { transform: translateX(100%); }
  100% { transform: translateX(-100%); }
}
/* Custom Navbar */
.navbar-custom {
  background: linear-gradient(135deg, #1b5e20, #43a047);
  box-shadow: 0 4px 20px rgba(0,0,0,0.15);
  transition: 0.3s;
}

/* Animated Brand */
.brand-animated {
  font-weight: 700;
  font-size: 18px;
  background: linear-gradient(90deg, #ffffff, cyan, #ffffff);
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

/* Nav Links */
.nav-animated {
  color: #fff !important;
  font-weight: 900;
  margin-left: 20px;
  position: relative;
  transition: 0.3s;
}

/* Hover Underline Animation */
.nav-animated::after {
  content: "";
  position: absolute;
  width: 0%;
  height: 2px;
  left: 0;
  bottom: -5px;
  background: cyan!important;
  transition: 0.3s;
}

.nav-animated:hover::after {
  width: 100%;
}

 
 /* Section Background */
.welcome-feature-section {
  background: linear-gradient(180deg, #f1f8f4, #ffffff);
  background: rgba(102, 187, 106, 0.12);
  position: relative;
  overflow: hidden;
}


.welcome-feature-section {
  position: relative;
  overflow: hidden;
}

/* LEFT Floating Circle */
.welcome-feature-section::before {
  content: "";
  position: absolute;
  width: 400px;
  height: 400px;
  background: #C8E6C9;
   
  border-radius: 50%;
  top: -150px;
  left: -150px;
  animation: floatLeft 12s infinite alternate ease-in-out;
}

/* RIGHT Floating Circle */
.welcome-feature-section::after {
  content: "";
  position: absolute;
  width: 400px;
  height: 400px;
  background:#C8E6C9;
  border-radius: 50%;
  bottom: -150px;
  right: -150px;
  animation: floatRight 14s infinite alternate ease-in-out;
}

/* Left Animation */
@keyframes floatLeft {
  from { transform: translate(0, 0); }
  to   { transform: translate(80px, 60px); }
}

/* Right Animation */
@keyframes floatRight {
  from { transform: translate(0, 0); }
  to   { transform: translate(-80px, -60px); }
}





/* Welcome Text */
.welcome-title {
  font-weight: 700;
  color: #2e7d32;
}

.welcome-text {
  font-size: 16px;
  color: #555;
  line-height: 1.8;
}
/* Attractive Glass Green Card */
.feature-highlight {
  position: relative;
  background: linear-gradient(145deg, #ffffff, #f3fbf4);
  border-radius: 18px;
  padding: 35px 25px;
  transition: all 0.4s ease;
  box-shadow: 0 15px 35px rgba(46, 125, 50, 0.08);
  overflow: hidden;
  z-index: 1;
  box-shadow:
  0 15px 35px rgba(46, 125, 50, 0.12),
  0 5px 15px rgba(0,0,0,0.06),
  inset 0 1px 0 rgba(255,255,255,0.6);
}

/* Soft Green Glow Background */
.feature-highlight::after {
  content: "";
  position: absolute;
  width: 200%;
  height: 200%;
  background: radial-gradient(circle at center,
              rgba(102,187,106,0.15),
              transparent 60%);
  top: -50%;
  left: -50%;
  transition: 0.6s;
  z-index: -1;
}

/* Animated Border Gradient */
.feature-highlight::before {
  content: "";
  position: absolute;
  inset: 0;
  border-radius: 18px;
  padding: 2px;
  background: linear-gradient(135deg, #66bb6a, #2e7d32, #81c784);
  background-size: 300% 300%;
  animation: borderMove 6s linear infinite;
  -webkit-mask: linear-gradient(#fff 0 0) content-box,
                linear-gradient(#fff 0 0);
  -webkit-mask-composite: xor;
  mask-composite: exclude;
  opacity: 0;
  transition: 0.4s;
}

/* Border Animation */
@keyframes borderMove {
  0% { background-position: 0% 50%; }
  50% { background-position: 100% 50%; }
  100% { background-position: 0% 50%; }
}

/* Hover Effects */
.feature-highlight:hover {
  transform: translateY(-12px);
  box-shadow: 0 25px 45px rgba(46, 125, 50, 0.18);
}

.feature-highlight:hover::before {
  opacity: 1;
}

.feature-highlight:hover::after {
  transform: rotate(15deg);
}


/* Icon */
.icon-highlight {
  width: 70px;
  height: 70px;
  background: linear-gradient(135deg, #2e7d32, #66bb6a);
  border-radius: 50%;
  color: #fff;
  font-size: 26px;
  display: flex;
  align-items: center;
  justify-content: center;
  margin: 0 auto;
}
 
 /* Background Image Section */
.services-section {
  position: relative;
  background: url('images/back1.avif') no-repeat center center/cover;
  min-height: 500px;
  color: black;
  overflow: hidden;
}

/* Green Overlay */
.services-section .overlay {
  position: absolute;
  inset: 0;
   background: linear-gradient(
              rgba(27, 94, 32, 0.45),
              rgba(76, 175, 80, 0.35)
            );
}

/* Service Cards */
.service-card {
  background: rgba(255, 255, 255, 0.95);
  border-radius: 15px;
  transition: 0.4s;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
  height: 100%;
}

/* Hover Effect */
.service-card:hover {
  transform: translateY(-10px);
  box-shadow: 0 20px 40px rgba(0, 0, 0, 0.25);
}

/* Icon */
.service-icon {
  font-size: 40px;
  color: #2e7d32;
}
 /* Login Nav Style */
.login-link {
  background: #4caf50;
  color: #fff !important;
  padding: 6px 18px;
  border-radius: 20px;
  transition: 0.3s;
}

.login-link:hover {
  background: #2e7d32;
  transform: translateY(-2px);
}

/* Modal Style */
.login-modal {
  border-radius: 15px;
  overflow: hidden;
  box-shadow: 0 20px 50px rgba(0,0,0,0.25);
}

/* Modal Header */
.login-modal .modal-header {
  background: linear-gradient(135deg, #4caf50, #2e7d32);
  color: #fff;
  border: none;
}

/* Button */
.login-modal .btn-success {
  background: #4caf50;
  border: none;
  transition: 0.3s;
}

.login-modal .btn-success:hover {
  background: #2e7d32;
}
 
</style>
<script language="Javascript" type="text/javascript">
 

function createRequestObject() {
    var tmpXmlHttpObject;
    if (window.XMLHttpRequest) {
            tmpXmlHttpObject = new XMLHttpRequest();
    } else if (window.ActiveXObject) {
        tmpXmlHttpObject = new ActiveXObject("Microsoft.XMLHTTP");
    }

    return tmpXmlHttpObject;
}


var http = createRequestObject();

function makeGetRequest(st) {
   // st=document.frm.state.value;
   
    http.open('get', 'Cities?state=' + st);
    http.onreadystatechange = processResponse;
    http.send(null);
}

function processResponse() {
    if(http.readyState == 4){
        var response = http.responseText;
        document.getElementById('cities').innerHTML = response;
    }
}
 
</script>


  </head>
  <body>
<section class="w3l-top-menu-1">
  <div class="top-animated">
    <div class="container">
      <div class="row align-items-center py-2">
        <div class="col-md-6 text-center text-md-left">
          <div class="scroll-text">
            <i class="fa fa-leaf"></i> Secure * Transparent * Tamper-Proof Agricultural Supply Chain
          </div>
        </div>
        <div class="col-md-6 text-center text-md-right">
          <span class="small">
            <i class="fa fa-link"></i> Powered by Blockchain Technology
          </span>
        </div>
      </div>
    </div>
  </div>
</section>

<section class="w3l-bootstrap-header">
  <nav class="navbar navbar-expand-lg navbar-dark navbar-custom py-3 fixed-top">
    <div class="container">

      <!-- Animated Brand Title -->
      <a class="navbar-brand brand-animated" href="/home">
        Blockchain-Based Supply Chain Transparency
        <span class="brand-sub">for Agricultural Produce</span>
      </a>

      <button class="navbar-toggler" type="button" data-toggle="collapse"
        data-target="#navbarSupportedContent">
        <span class="navbar-toggler-icon"></span>
      </button>

      <div class="collapse navbar-collapse" id="navbarSupportedContent">
        <ul class="navbar-nav ml-auto">

          <li class="nav-item">
            <a class="nav-link nav-animated" href="/home">Home</a>
          </li>
 
<li class="nav-item">
  <a class="nav-link login-link" href="#" data-toggle="modal" data-target="#registerModal">
    SignUp
  </a>
</li>
        
          
<li class="nav-item">
  <a class="nav-link login-link" href="#" data-toggle="modal" data-target="#loginModal">
    SignIn
  </a>
</li>
        </ul>
      </div>

    </div>
  </nav>
</section>

<section class="w3l-main-slider" id="home">
  <!-- main-slider -->
  <div class="companies20-content">
   
    <div class="owl-one owl-carousel owl-theme">
      <div class="item">
        <li>
          <div class="slider-info banner-view bg bg2" data-selector=".bg.bg2">
            <div class="banner-info">
              <div class="container">
                <div class="banner-info-bg mx-auto text-center">
                  <h5> </h5>
                  </div>
                
              </div>
            </div>
          </div>
        </li>
      </div>
      <div class="item">
        <li>
          <div class="slider-info  banner-view banner-top1 bg bg2" data-selector=".bg.bg2">
            <div class="banner-info">
              <div class="container">
                <div class="banner-info-bg mx-auto text-center">
                  <h5> </h5>
                   
                </div>
              </div>
            </div>
          </div>
        </li>
      </div>
      <div class="item">
        <li>
          <div class="slider-info banner-view banner-top2 bg bg2" data-selector=".bg.bg2">
            <div class="banner-info">
              <div class="container">
                <div class="banner-info-bg mx-auto text-center">
                  <h5> </h5>
                 
                </div>
              </div>
            </div>
          </div>
        </li>
      </div>
      <div class="item">
        <li>
          <div class="slider-info banner-view banner-top3 bg bg2" data-selector=".bg.bg2">
            <div class="banner-info">
              <div class="container">
                <div class="banner-info-bg mx-auto text-center">
                  <h5> </h5>
                  
                </div>
              </div>
            </div>
          </div>
        </li>
      </div>
    </div>
  </div>

</div>


  <script src="assets/js/owl.carousel.js"></script>
  <!-- script for -->
  <script>
    $(document).ready(function () {
      $('.owl-one').owlCarousel({
        loop: true,
        margin: 0,
        nav: false,
        responsiveClass: true,
        autoplay: false,
        autoplayTimeout: 5000,
        autoplaySpeed: 1000,
        autoplayHoverPause: false,
        responsive: {
          0: {
            items: 1,
            nav: false
          },
          480: {
            items: 1,
            nav: false
          },
          667: {
            items: 1,
            nav: true
          },
          1000: {
            items: 1,
            nav: true
          }
        }
      })
    })
  </script>
  <!-- //script -->
  <!-- /main-slider -->
</section><section class="welcome-feature-section py-5">
  <div class="container">

    <!-- Welcome Content -->
    <div class="row justify-content-center mb-5">
      <div class="col-lg-10 text-center">
        <h2 class="welcome-title">
          Blockchain-Based Supply Chain Transparency
        </h2>
        <p class="welcome-text mt-3">
          A secure and transparent platform integrating farmers, processors,
          distributors, retailers, and customers into a unified blockchain network.
          Every transaction is immutably recorded using AES encryption and SHA-2
          hashing, ensuring trust, fairness, and data integrity across the
          agricultural supply chain.
        </p>
      </div>
    </div>

    <!-- Feature Grids -->
    <div class="row">

      <div class="col-md-4 mb-4">
        <div class="feature-highlight text-center p-4">
          <div class="icon-highlight">
            <i class="fa fa-leaf"></i>
          </div>
          <h5 class="mt-3 font-weight-bold">Natural Products</h5>
          <p class="text-muted">
            Authentic agricultural produce tracked directly from farm to market.
          </p>
        </div>
      </div>

      <div class="col-md-4 mb-4">
        <div class="feature-highlight text-center p-4">
          <div class="icon-highlight">
            <i class="fa fa-link"></i>
          </div>
          <h5 class="mt-3 font-weight-bold">Supply Chain Transparency</h5>
          <p class="text-muted">
            Complete traceability of products using immutable blockchain records.
          </p>
        </div>
      </div>

      <div class="col-md-4 mb-4">
        <div class="feature-highlight text-center p-4">
          <div class="icon-highlight">
            <i class="fa fa-lock"></i>
          </div>
          <h5 class="mt-3 font-weight-bold">Secure Data Management</h5>
          <p class="text-muted">
            Encrypted transactions prevent tampering and ensure data authenticity.
          </p>
        </div>
      </div>

    </div>
  </div>
</section>

<section class="services-section py-5" id="services">
  <div class="overlay"></div>
  <div class="container position-relative">

    <!-- Section Title -->
    <div class="text-center text-white mb-5">
      <h2 class="font-weight-bold text-white">Our Services</h2>
      <p>Blockchain-powered transparency across the agricultural supply chain</p>
    </div>

    <div class="row">

      <div class="col-md-4 mb-4">
        <div class="service-card text-center p-4">
          <i class="fa fa-database service-icon"></i>
          <h5 class="mt-3 font-weight-bold">Product Registration</h5>
          <p>Farmers securely register agricultural produce onto the blockchain ledger.</p>
        </div>
      </div>

      <div class="col-md-4 mb-4">
        <div class="service-card text-center p-4">
          <i class="fa fa-exchange service-icon"></i>
          <h5 class="mt-3 font-weight-bold">Order Processing</h5>
          <p>Secure transaction management between stakeholders.</p>
        </div>
      </div>

      <div class="col-md-4 mb-4">
        <div class="service-card text-center p-4">
          <i class="fa fa-search service-icon"></i>
          <h5 class="mt-3 font-weight-bold">Supply Chain Tracking</h5>
          <p>Complete transparency from farm gate to retail shelf.</p>
        </div>
      </div>

    </div>
  </div>
</section>
  

<!-- FOOTER -->
<footer class="text-center text-white py-4" style="background:linear-gradient(135deg,#1b5e20,#43a047);">
  <div class="container">
    <p class="mb-0">&copy; 2026 Blockchain-Based Agricultural Supply Chain System</p>
  </div>
   <!-- move top -->
  <button onclick="topFunction()" id="movetop" title="Go to top">
    <span class="fa fa-angle-up"></span>
  </button>
  <script>
    // When the user scrolls down 20px from the top of the document, show the button
    window.onscroll = function () {
      scrollFunction()
    };

    function scrollFunction() {
      if (document.body.scrollTop > 20 || document.documentElement.scrollTop > 20) {
        document.getElementById("movetop").style.display = "block";
      } else {
        document.getElementById("movetop").style.display = "none";
      }
    }

    // When the user clicks on the button, scroll to the top of the document
    function topFunction() {
      document.body.scrollTop = 0;
      document.documentElement.scrollTop = 0;
    }
  </script>
  <!-- /move top -->
</footer>
  <!-- Login Modal -->
<div class="modal fade" id="loginModal" tabindex="-1" role="dialog">
  <div class="modal-dialog modal-dialog-centered" role="document">
    <div class="modal-content login-modal">

      <div class="modal-header">
        <h5 class="modal-title">User Login</h5>
        <button type="button" class="close" data-dismiss="modal">
          <span>&times;</span>
        </button>
      </div>

      <div class="modal-body">
        <div class="row">
          
          <!-- Login Form -->
          <div class="col-md-6">
            <form  id="loginForm"   >
              
              <div class="form-group">
                <label>User ID</label>
                <input type="text" class="form-control" required name="txtuserid" id="txtuserid">
              </div>

              <div class="form-group">
                <label>Password</label>
                <input type="password" class="form-control" required name="txtpass" id="txtpass">
              </div>

              <button type="submit" class="btn btn-success btn-block">
                Submit
              </button>

              <div class="text-center mt-3">
                <a href="forgot">Password Recovery</a>
              </div>

            </form>
          </div>

          <!-- Image -->
          <div class="col-md-6 d-none d-md-block text-center">
            <img src="assets/images/login.gif" class="img-fluid" alt="Login">
          </div>

        </div>
      </div>

    </div>
  </div>
</div>
  <!-- Registration Modal -->
<div class="modal fade" id="registerModal" tabindex="-1">
  <div class="modal-dialog modal-lg modal-dialog-centered">
    <div class="modal-content">

      <div class="modal-header bg-success text-white">
        <h5 class="modal-title">User Registration</h5>
        <button type="button" class="close text-white" data-dismiss="modal">
          &times;
        </button>
      </div>

      <div class="modal-body">

        <form id="regForm">

          <div class="row">

            <div class="col-md-6 mb-3">
              <label>User Name</label>
              <input type="text" name="name" class="form-control" required>
            </div>

            <div class="col-md-6 mb-3">
              <label>User ID</label>
              <input type="text" name="userid"  id="userid" class="form-control" required onchange="checkUserid(this.value)">

<small id="useridMsg"></small>
              
            </div>

            <div class="col-md-6 mb-3">
              <label>Password</label>
              <input type="password" name="pass" class="form-control" required>
            </div>

            <div class="col-md-6 mb-3">
              <label>Mobile</label>
              <input type="text" name="mobile" pattern="^\d{10}$" class="form-control">
            </div>

            <div class="col-md-6 mb-3">
              <label>Email</label>
              <input type="email" name="email" class="form-control" required>
            </div>

            <div class="col-md-6 mb-3">
              <label>Gender</label><br>
              <input type="radio" name="gender" value="Male" checked> Male
              <input type="radio" name="gender" value="Female"> Female
            </div>

            <div class="col-md-6 mb-3">
              <label>User Type</label>
              <select name="utype" class="form-control" required>
                <option value="">--Select--</option>
                <option value="farmer">Farmer</option>
                <option value="processor">Processor</option>
                <option value="distributor">Distributor</option>
                <option value="retailer">Retailer</option>
                <option value="customer">Customer</option>
              </select>
            </div>
 <%
									 GetStateNCities obj=new GetStateNCities();
									 obj.getStates();
									 List<States> lst=obj.getLststate();
									 %>
            <div class="col-md-6 mb-3">
              <label>State</label>
              <select name="state" class="form-control" required onchange="makeGetRequest(this.value)">
                <option value="">--Select--</option>
                <% for(int i=0;i<lst.size();i++){ %>
                <option value="<%=lst.get(i).getState()%>">
                  <%=lst.get(i).getState()%>
                </option>
                <% } %>
              </select>
            </div>

            <div class="col-md-6 mb-3">
              <label>City</label>
              <div id="cities"></div>
            </div>

            <div class="col-md-12 mb-3">
              <label>Address</label>
              <textarea name="addr" rows="3" class="form-control"></textarea>
             <input type="hidden" value="NA" name="dob" class="form-control" required>
            </div>

           

          </div>

          <div class="text-center">
            <button type="submit" class="btn btn-success px-4">
              Register
            </button>
          </div>

        </form>

        <div id="regMsg" class="text-center mt-3"></div>

      </div>
    </div>
  </div>
</div>
  
 <!--  //services section -->
 
 
<script src="assets/js/jquery-3.3.1.min.js"></script>
<script src="assets/js/lightbox-plus-jquery.min.js"></script>

	 
 

<script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.0/dist/umd/popper.min.js"
  integrity="sha384-Q6E9RHvbIyZFJoft+2mJbHaEWldlvI9IOYy5n3zV9zzTtmI3UksdQRVvoxMfooAo" crossorigin="anonymous">
</script>
<script src="https://stackpath.bootstrapcdn.com/bootstrap/4.4.1/js/bootstrap.min.js"
  integrity="sha384-wfSDF2E50Y2D1uUdj0O3uMBJnjuUD4Ih7YwaYd1iqfktj0Uod8GCExl3Og8ifwB6" crossorigin="anonymous">
</script>

<!-- Template JavaScript -->
<script src="assets/js/all.js"></script>
<!-- Smooth scrolling -->
<!-- <script src="assets/js/smoothscroll.js"></script> -->
<script src="assets/js/owl.carousel.js"></script>
<script>
$(document).ready(function() {

    $("#loginForm").on("submit", function(e) {
        e.preventDefault();

        console.log("Form Submitted"); // debug

        $.ajax({
            url: "login",
            type: "POST",
            data: {
                txtuserid: $("#txtuserid").val(),
                txtpass: $("#txtpass").val()
            },
            success: function(response) {

                console.log("Server Response:", response);

                if(response.startsWith("success")) {

                    var userType = response.split(":")[1];
                    window.location.href = userType + ".jsp";

                } else if(response === "fail") {

                    alert("Invalid User ID or Password!");

                } else {

                    alert("Server Error. Try Again.");
                }

            },
            error: function(xhr, status, error) {
                console.log(error);
                alert("Connection Error!");
            }
        });

    });

});
</script>
 <script>
$(document).ready(function(){

  $("#regForm").submit(function(e){
    e.preventDefault();

    $.ajax({
      url: "RegUser",
      type: "POST",
      data: $(this).serialize(),
      success: function(response){

        if(response.trim() === "success"){
          $("#regMsg").html(
            "<div class='alert alert-success'>Registration Successful!</div>"
          );
          $("#regForm")[0].reset();
        }
        else{
          $("#regMsg").html(
            "<div class='alert alert-danger'>Registration Failed!</div>"
          );
        }

      },
      error: function(){
        $("#regMsg").html(
          "<div class='alert alert-danger'>Server Error!</div>"
        );
      }
    });

  });

});
</script>
 <script>
function checkUserid(userid){
	//alert(userid);
    if(userid.length < 3){
        $("#useridMsg").html("");
        return;
    }

    $.ajax({
        url: "CheckUserid",
        type: "GET",
        data: { userid: userid },

        success: function(response){

            if(response.trim() === "exists"){

                $("#useridMsg")
                  .html("<span style='color:red'>UserID already exists! Choose another.</span>");

                // Clear textbox
                $("#userid").val("");

                // Focus again
                $("#userid").focus();
            }
            else{

                $("#useridMsg")
                  .html("<span style='color:green'>UserID is available <i class='fa fa-check'></i></span>");
            }

        }
    });
}
</script>
<script>
  $(function () {
    $('.navbar-toggler').click(function () {
      $('body').toggleClass('noscroll');
    })
  });
</script>
<!-- jQuery first, then Popper.js, then Bootstrap JS -->
 

<!-- script for -->
<script>
  $(document).ready(function () {
    $('.owl-one').owlCarousel({
      loop: true,
      margin: 0,
      nav: true,
      responsiveClass: true,
      autoplay: false,
      autoplayTimeout: 5000,
      autoplaySpeed: 1000,
      autoplayHoverPause: false,
      responsive: {
        0: {
          items: 1,
          nav: false
        },
        480: {
          items: 1,
          nav: false
        },
        667: {
          items: 1,
          nav: true
        },
        1000: {
          items: 1,
          nav: true
        }
      }
    })
  })
</script>
<!-- //script -->


 
</body>
</html>