<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<% 
 if(session.getAttribute("uid")==null)
 {
	out.print("<script>alert('Unauthorised access,Please login to visit this page.');window.location.href='../signup.jsp';</script>"); 
 }
%>

<!-- Header Start -->
        <div id="Header" class="row "style="background-color:#7D6608;">
            <!-- LOGO -->
            <div class="col-sm-2 " style="min-height: 100px;">
                <img src="../imgs/userzonepic/sanskar1.png" width="70%" class="pic-radius"  style="height: 100px;  border-radius:50%;"/>
            </div>

            <!-- Title/Project Name -->
            <div class="col-sm-8 text-white  "style="min-height: 100px;text-align:center;padding-top:19px;" >
                <h1><i><b>Sanskar group of institution</b></h1>
                <h3> Student Panel</i></h3>
            </div>
            <!-- Profile Pic and Username -->
            
            <%
            Dbm dbm=new Dbm();
            String cmd="select * from student_master where emailid='"
            +session.getAttribute("uid")+"'";
            ResultSet rs=dbm.dql(cmd);
            while(rs.next())
            {%>           
             <div class="col-sm-2 text-center text-white" style="min-height: 
             100px;padding-top: 5px;">
               <a href="profile.jsp" style="color:white; text-decoration:none;"> <img src="../imgs/profile-picture/<%= rs.getString(7)%>" id="upic" />
                <div id="uname"><%= rs.getString(1)%>
                </a>
                </div>
            </div>            	
           <% }
            %>      
        </div>
        <!-- Header Ends -->
        <!-- Navbar Start -->
        <div class="row">
            <div class="col-sm-12" style="margin: 0px;padding: 0px;">
                <nav class="navbar navbar-expand-sm navbar-dark " style="background-color: #566573;">
                    <!-- Brand -->
                    <!-- Links -->
                    <ul class="navbar-nav">
                      <li class="nav-item">
                        <a class="nav-link" href="udashboard.jsp"><i class="bi bi-house-door"></i> Dashboard</a>
                      </li>
                       <li class="nav-item">
                        <a class="nav-link" href="feedback.jsp"><i class="bi bi-phone"></i> Feedback</a>
                      </li>
                          
                       <li class="nav-item">
                         <a class="nav-link" href="profile.jsp"><i class="bi bi-person"></i> My Profile</a>
                        
                        </li>
                      
                       <li class="nav-item">
                        <a class="nav-link" href="changepasword.jsp"><i class="bi bi-key"></i> Change Password</a>
                          
                          </li>
                      
                       <li class="nav-item">
                       <a class="nav-link" href="../common-pages/logout.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a>
                       
                        </li>
                      
                      
                     
                  
                      
                    </ul>
                  </nav>
            </div>
        </div>
        <!-- Navbar End -->