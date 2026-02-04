<% 
 if(session.getAttribute("aid")==null)
 {
	out.print("<script>alert('Unauthorised access,Please login to visit this page.');window.location.href='../signup.jsp';</script>"); 
 }
%>

<!-- Header Start -->
        <div id="Header" class="row "style="background-color:#7D6608; min-height:0px;padding-bottom:0px;">
            <!-- LOGO -->
            <div class="col-sm-2 " style="">
               <img src="../imgs/magiclogo1.png" width="80%"  style="height: 80%; "/>
            
            
            </div>

            <!-- Title/Project Name -->
            <div class="col-sm-8 text-white  "style="min-height: 100px;text-align:center;padding-top:19px;" >
                <h1 style="color:white; "><i>Sanskar Group Of Institution</h1>
                <h3>Admin Panel</i> </h3>
            </div>
            <!-- Profile Pic and Username -->
            <div class="col-sm-2 text-center text-white" style="padding-top: 30px; border-radius:50%;">
                <img src="../imgs/userzonepic/vaibhav1.jpg" id="upic" style="border-radius:50%;" />
                <div id="uname">Mr. Vaibhav Ratna singh</div>
            </div>
        </div>
        <!-- Header Ends -->
       
        
        <!-- Navbar Start -->
        <div class="row">
            <div class="col-sm-12" style="margin:0px;padding: 0px;">
                <nav class="navbar navbar-expand-sm navbar-dark " style="background-color: #566573;">
                    <!-- Brand -->
                    <!-- Links -->
                    <ul class="navbar-nav">
                      <li class="nav-item">
                        <a class="nav-link" href="adashboard.jsp"><i class="bi bi-house-door"></i> Dashboard</a>
                      </li>
                      <li class="nav-item">
                        <a class="nav-link" href="enquiry.jsp"><i class="bi bi-phone"></i> Enquiry</a>
                      </li>
                      <li class="nav-item">
                        <a class="nav-link" href="sendsms.jsp"><i class="bi bi-send"></i>  Send SMS </a>
                      </li>
                      <li class="nav-item">
                        <a class="nav-link" href="sendemail.jsp"><i class="bi bi-bag"></i> Send Email</a>
                      
                  
                      <!-- Dropdown -->
                      <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" id="navbardrop" data-toggle="dropdown">
                            <i class="bi bi-gear"></i> Settings
                        </a>
                        <div class="dropdown-menu">
                          <a class="dropdown-item" href="changepassword.jsp"><i class="bi bi-key"></i> Change Password</a>
                          <a class="dropdown-item" href="../common-pages/logout.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a>
                        </div>
                      </li>
                    </ul>
                  </nav>
            </div>
        </div>
        <!-- Navbar End -->