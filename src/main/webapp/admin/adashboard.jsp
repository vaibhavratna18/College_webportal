<html>

<head>

    <title>Admin Dashboard </title>
  <%@ include file="common/links.jsp" %>
</head>


<body>
    <div class="container-fluid">
        <%@ include file="common/header.jsp" %>
        
        <!--Main Body Start  -->
        <div class="row" style="min-height: 600px;">
           
            <div class="col-sm-12">
                <div class="row text-white align-items-center" style="padding: 0% 0% 0% 5%;">
                    <a href="addcourse.jsp"class="col-sm-2 navbox"><i class="bi bi-pc-display-horizontal h1"></i><div class="h5"> Add Course</div></a>
  		            <a href="feedback.jsp"class="col-sm-2 navbox"><i class="bi bi-pencil h1" ></i> <div class="h5"> View Feedback</div></a>
                    <a href="studentdetail.jsp" class="col-sm-2 navbox"><i class="bi bi-person-circle h1"></i> <div class="h5">  Student Detail</div></a>
                     <a href="enquiry.jsp" class="col-sm-2 navbox"><i class="bi bi-phone h1"></i> <div class="h5"> View Enquiry </div></a>
                    
                </div>


                
                
                   <div class="row text-white align-items-center" style="padding: 0% 0% 0% 5%;">
                    <a href="addmember.jsp"class="col-sm-2 navbox" ><i class="bi bi-person-badge h1"></i> <div class="h5" >Add Faculty</div></a>
                    <a href="viewtask.jsp"class="col-sm-2 navbox"><i class="bi bi-pen h1"></i> <div class="h5">View Tasks</div></a>
                    <a href="notification.jsp"class="col-sm-2 navbox"><i class="bi bi-envelope-open-fill h1"></i> <div class="h5"> Add Notification</div></a>
                    <a href="astudymaterial.jsp"class="col-sm-2 navbox"><i class="bi bi-book h1"></i> <div class="h5"> Study Material</div></a>
                    
                  
            
        </div>
       
        </div>
        </div>
        <!--Main Body End  -->
        
      <%@ include file="common/footer.jsp" %>
</body>

</html>