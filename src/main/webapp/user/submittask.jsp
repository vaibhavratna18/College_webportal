<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<html>

<head>

    <title>Submit Task </title>
  <%@ include file="common/links.jsp" %>
</head>
      
      
<body>
    <div class="container-fluid">
        <%@ include file="common/header.jsp" %>
        
        <!--Main Body Start  -->
        <div class="row" style="min-height: 600px;">
            <div class="col-sm-2"></div>
            <div class="col-sm-8">
            
              <h1 class="text-center text-primary" style="margin-top:30px; margin-bottom:30px; "><b>Task<b></h1>
                <div class="row" style="width:60%; margin-left:165px; bg-color:gray;">
                    <div class="col-sm-12 " id="uploadbox" style="background-color:#7D6608;">
                        <form action="savesubmittask.jsp" method="post" enctype="multipart/form-data">
						 <!-- Subject-->
						  <input type="text" name="name" id="upsubject" placeholder="Name of Student" class="form-control" style="margin-bottom:20px;"/>
							
                            <input type="text" name="uptask" id="upsubject" placeholder="Name of Task" class="form-control" style="margin-bottom:20px;"/>
							
                            <!-- Title -->
                            <input type="text" name="uptopic" id="uptopic" placeholder="Topic.." class="form-control" style="margin-bottom:20px;" />
						
                            <!-- Description -->
                            <div class="form-control"style="background-color:; margin-bottom:0px; margin-top:20px;">
                                 Choose the task file&nbsp;<input type="file" name="upfile" id="upfile"   />
                            </div>
                            <button type="submit" class="btn btn-block btn-success" style="margin-top:50px;">Save</button>
                        </form>
                        </div>
                </div>
           
            
            </div>
            <div class="col-sm-2"></div>
           
           
           
        </div>
        
       
        
        <!--Main Body End  -->
        
      <%@ include file="common/footer.jsp" %>
</body>

</html>
        
         
        <!--Main Body End  -->
        
      <%@ include file="common/footer.jsp" %>
</body>

</html>