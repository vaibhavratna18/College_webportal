<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<html>

<head>

    <title>Add member </title>
  <%@ include file="common/links.jsp" %>
</head>
      
      
<body>
    <div class="container-fluid">
        <%@ include file="common/header.jsp" %>
        
        <!--Main Body Start  -->
        <div class="row" style="min-height: 600px;">
            <div class="col-sm-2"></div>
            <div class="col-sm-8">
            
              <h1 class="text-center text-primary" style="margin-top:30px; margin-bottom:30px; "><b> Add member<b></h1>
                <div class="row" style="width:60%; margin-left:165px; bg-color:gray;">
                    <div class="col-sm-12 " id="uploadbox" style="background-color:#7D6608;">
                        <form action="savemember.jsp" method="post" enctype="multipart/form-data">
						 <!-- Subject-->
                            <input type="text" name="name" id="upsubject" placeholder="Name of Member" class="form-control" style="margin-bottom:20px;"/>
							
                            <!-- Title -->
                            <input type="text" name="qualification"  placeholder="Qualification..." class="form-control" style="margin-bottom:20px;" />
						
						 <input type="text" name="experience"  placeholder="Experience" class="form-control" style="margin-bottom:20px;" />
						 <input type="text" name="faculty"  placeholder="Faculty" class="form-control" style="margin-bottom:20px;" />
						
						 <input type="text" name="designation"  placeholder="Designation.." class="form-control" style="margin-bottom:20px;" />
						
                            <div class="form-control"style="background-color:; margin-bottom:0px; margin-top:20px;">
                               Profile-picture:- &nbsp;&nbsp;  <input type="file" name="upfile" id="upfile"   />
                            </div>
                            <button type="submit" class="btn btn-block btn-success" style="margin-top:50px;">Add</button>
                        </form>
                        </div>
                </div>
           
            
            </div>
            <div class="col-sm-2"></div>
           
           
           
        </div>
        
        
         <div class="row" style="min-height: 600px;">
            <div class="col-sm-2"></div>
            <div class="col-sm-8">
            <h1 style="text-align: center; margin:2.5% 0 2.5% 0;"> All Members </h1>
            
            <%
              Dbm dbm=new Dbm();
            String cmd="select * from faculty  ";
            ResultSet rs=dbm.dql(cmd);
            int count=1;
            out.print("<table class='table table-bordered table-hover'> <tr style="+
            "'background-color:gray; '><th>SN</th><th>Name</th><th>Picture</th><th>"+
            " Qualifications</th><th>Experience</th><th>Faculty</th><th>Designation</th><th>Delete</th></tr>");
            
            while(rs.next())
            {
            	out.print("<tr><td>"+count+"</td><td>"+rs.getString(2)+"</td><td><img src='.."+rs.getString(7)+"' height='50px' width='50px' /></td><td>"+rs.getString(3)+
            "</td><td>"+rs.getString(4)+"</td><td>"+rs.getString(5)+"</td><td>"+rs.getString(6)+"</td><td><a href='deletemember.jsp?id="+rs.getString(1)+
            "'>Delete</a></td></tr>");
            	count++;
            }
              out.print("</table>");
            %>
            </div>
            <div class="col-sm-2"></div>
           
           
           
        </div>
        <!--Main Body End  -->
        
      <%@ include file="common/footer.jsp" %>
</body>

</html>