<html>

<head>

    <title>user Dashboard </title>
  <%@ include file="common/links.jsp" %>
</head>

<body>
    <div class="container-fluid">
        <%@ include file="common/header.jsp" %>
        
        <!--Main Body Start  -->
        <div class="row" style="min-height: 600px;">
            <div class="col-sm-1"></div>
            <div class="col-sm-10">
                <div class="row text-white align-items-center" style="padding: 0% 0% 0% 20%;">
                    <a href="downloadstudymaterial.jsp" class="col-sm-4 navbox"><i class="bi bi-cloud-arrow-down h1"></i> <div class="h5">Study Material</div></a>
                    <a href="feedback.jsp"class="col-sm-4 navbox"><i class="bi bi-telephone h1"></i><div class="h5">Feedback</div></a>
                    
                </div>


                
                
                   <div class="row text-white align-items-center" style="padding: 0% 0% 0% 20%;">
                     <a href="submittask.jsp"class="col-sm-4 navbox"><i class="bi bi-cloud-upload h1"></i> <div class="h5">Submit Task</div></a>
                     <a href="profile.jsp"class="col-sm-4 navbox"><i class="bi bi-person h1"></i> <div class="h5">My Profile </div></a>
                    
                    
                  
            
        </div>
       
        </div>
        </div>
        <!--Main Body End  -->
        
      <%@ include file="common/footer.jsp" %>
</body>

</html>