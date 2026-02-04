<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<html>

<head>

    <title>Profile </title>
  <%@ include file="common/links.jsp" %>
</head>
      
      
<body>
    <div class="container-fluid">
        <%@ include file="common/header.jsp" %>
        
        <!--Main Body Start  -->
        
        
        
            <div class="row" style="margin: 2%; min-height:500px;">
            <div class="col-sm-2"></div>
            <div class="col-sm-8 border border-primary rounded  bg-light" id="profilebox" style="padding:2% ;">
                <h1 class="text-center text-primary">My Profile</h1>
            
                <form method="post" action="#" enctype="multipart/form-data">
                <div class="row">
                    <!-- Profile Pic -->
				        <div class="col-sm-4 ">
                            <div class="row">
                                <div class="col-sm-12 text-center">
                                    <img src="imgs/vaibhav1.jpg" 
                                    id="userpic" />
                                </div>
                            </div>
                             <div style="min-height: 75px;margin:20px 0px;">
                                    <input type="file" name="usernpic" id="usernpic">
                            </div>
                        </div>
                        <!-- Profile Details -->
                        <div class="col-sm-8">
                            <span class="form-control" style="cursor: not-allowed;">Vaibhav Ratna Singh</span>
                            <!-- Name -->
                           
                            <div class="form-control">
                            
                                </div>
                                </div>
                        
                    </div>
                </form>



                </div>
            <div class="col-sm-2"></div>
        </div> 
        
        
        <!--Main Body End  -->
        
      <%@ include file="common/footer.jsp" %>
</body>

</html>