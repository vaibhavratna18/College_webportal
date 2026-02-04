<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<html>

<head>

    <title>Enquiry Dashboard </title>
  <%@ include file="common/links.jsp" %>
</head>
      
      
<body>
    <div class="container-fluid">
        <%@ include file="common/header.jsp" %>
        
        <!--Main Body Start  -->
        <div class="row" style="min-height: 600px;">
            <div class="col-sm-2"></div>
            <div class="col-sm-8">
            <h1 style="text-align: center; margin:2.5% 0 2.5% 0;"> Enquiry Management </h1>
            
            <%
              Dbm dbm=new Dbm();	
            String cmd="select * from enquiry order by enquiry_dt desc";
            ResultSet rs=dbm.dql(cmd);
            int count=1;
            out.print("<table class='table table-bordered table-hover'> <tr style='background-color:gray; '><th>SN</th><th>Name</th><th>Email</th><th>Contact number</th><th>Message</th><th>Date time</th></tr>");
            
            while(rs.next())
            {
            	out.print("<tr><td>"+count+"</td><td>"+rs.getString(2)+"</td><td>"+rs.getString(3)+"<a href='sendemail.jsp?email="+rs.getString(3)+"&subject=Reply on your Enquiry.' style='text-decoration:none'>Reply</a></td><td>"+rs.getString(4)+"</td><td>"+rs.getString(5)+"</td><td>"+rs.getString(6)+"</td></tr>");
            	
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