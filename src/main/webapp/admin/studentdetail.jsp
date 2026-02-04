<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<html>

<head>

    <title>Student's details</title>
  <%@ include file="common/links.jsp" %>
</head>
      
      
<body>
    <div class="container-fluid">
        <%@ include file="common/header.jsp" %>
        
        <!--Main Body Start  -->
      
           
        
        
        <div class="row" style="min-height: 600px;">
            <div class="col-sm-2"></div>
            <div class="col-sm-8">
            
            <h1 style="text-align: center; margin:2.5% 0 2.5% 0;"> Student's details</h1>
            
            <form action="studentdetail.jsp" >
               <center> 
               <input type="text" name="searchtxt" class="form-control" style=" width:500px; display:inline;" placeholder="Search by Name ,Email ,Course ,Mobile No or Address...." />
               <input type="submit" value="Search" class="btn btn-info " style=" height:35px; width:125px; margin-bottom: 5px;" /> 
               
                </center>         
            </form>
            <%
              Dbm dbm=new Dbm();
            String searchtxt=request.getParameter("searchtxt");
            String cmd="";
            if(searchtxt!=null)
            {
            	cmd="select * from student_master where emailid like'%"+searchtxt+
            		"%' or name like'%"+searchtxt+"%' or address like'%"+searchtxt+
            		"%' or mobileno like'%"+searchtxt+"%' or course like'%"+searchtxt+
            		"%' order by reg_dt desc";
            }
            else
            {
            cmd="select * from student_master order by reg_dt desc";
            }
            ResultSet rs=dbm.dql(cmd);
            int count=1;
            out.print("<table class='table table-bordered table-hover'style='margin-left:0px;'> <tr style="+
            "'background-color:gray; '><th>SN</th><th>Profile-picture</th><th>Name</th><th>Gender</th><th>Course</th><th>"+
            "Email-I'd 	</th><th>Mobile Number</th><th>Address</th><th>Date-time</th></tr>");
            
            while(rs.next())
            {
            	out.print("<tr><td>"+count+"</td><td><img src='../imgs/profile-picture/"+rs.getString(7)+"' height='50px;' width='50px;' /></td><td>"
            +rs.getString(1)+"</td><td>"+rs.getString(2)+"</td><td>"+rs.getString(3)+"</td><td>"+rs.getString(4)+"</td><td>"+rs.getString(5)+"</td><td>"+rs.getString(6)+"</td><td>"+rs.getString(8)+"</td></tr>");
            	count++;
            }
              out.print("</table>");
            %>
            </div>
            <div class="col-sm-2"></div>
           
           
           
        </div>
        <!--Main Body End  -->
        
      <%@ include file="common/footer.jsp" %>
      </div>
</body>

</html>