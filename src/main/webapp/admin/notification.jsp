<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<html>

<head>

    <title>Notification Management</title>
  <%@ include file="common/links.jsp" %>
</head>
      
      
<body>
    <div class="container-fluid">
        <%@ include file="common/header.jsp" %>
        
        <!--Main Body Start  -->
        <div class="row" style="min-height: 600px;">
            <div class="col-sm-2"></div>
            <div class="col-sm-8">
            <h1 style="text-align: center; margin:2.5% 0 2.5% 0;">Notification  Management </h1>
            
              <div class="row" style="width:100%;">
              <div class="col-sm-3"></div>
              <div clas="col-sm-6" style="background:gray; border:2px solid white; border-radius:8px; margin-left:140px; width:70%;">
                <form action="savenotification.jsp">
                <h3 style="text-align: center; color: white; margin:1% 0 1% 0 ; ">Add Notification</h3>
                <div class="form-group col-sm-12" style="">
                <i class="fa fa-user" aria-hidden="true"> </i>&emsp; <label>Notification</label><br>
                <textarea class="form-control" name="notification" placeholder="Enter notifications here" rows="6"></textarea>
                
                </div>
                <div class="form-group col-sm-12">
                <i class="fa fa-user" aria-hidden="true"></i>&emsp;<label>Link</label><br>
                <input type="text" class="form-control" name="link" placeholder="Enter notification link here..." />
                
                </div>
                <div class="col-sm-12 text-center">
                <input type="submit" name="submit" value="submit" style="color:skyblue; background:white; width:250px; height:40px;border:none; font-weight:bold; border-radius:8px;" />
                
                </div>
                
                </form>
              </div>
              <div class="col-sm-3"></div>
              
              </div>
              <br><hr style="background:silver;"><br>
           
            
            </div>
            <div class="col-sm-2"></div>
           
           </div>
           
        
        
        <div class="row" style="min-height: 600px;">
            <div class="col-sm-2"></div>
            <div class="col-sm-8">
            <h1 style="text-align: center; margin:2.5% 0 2.5% 0;"> Enquiry Management </h1>
            
            <%
              Dbm dbm=new Dbm();
            String cmd="select * from notification order by notification_dt desc";
            ResultSet rs=dbm.dql(cmd);
            int count=1;
            out.print("<table class='table table-bordered table-hover'> <tr style="+
            "'background-color:gray; '><th>SN</th><th>Notification</th><th>Link</th><th>"+
            "Date Time</th><td>Delete</td></tr>");
            
            while(rs.next())
            {
            	out.print("<tr><td>"+count+"</td><td>"+rs.getString(2)+"</td><td>"
            +rs.getString(4)+"</td><td>"+rs.getString(3)+
            "</td><td><a href='deletenotification.jsp?id="+rs.getString(1)+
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
      </div>
</body>

</html>