<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<html>
  <head>
    <title>College project about us</title>
	<%@ include file="common-pages/links.jsp" %>
	
  </head>
  <body>
    <div id="outer" class="container-fluid">
	<%@ include file="common-pages/header.jsp" %>
	<%@ include file="common-pages/menu.jsp" %>
	
	
		<div id="main" class="row"   style="padding: 1.5% 10% 1.5% 10% ; min-height:600px; background-color:#CACFD2;">
	
	<div class="row" style="">
            <div class="col-sm-2"></div>
            <div class="col-sm-8">
            <h1 style="text-align: center; margin:2.5% 0 2.5% 0; color:#7D6608;"><b><u> Our Faculty</u></b><span class="fas fa-person"></span> </h1>
            
            <%
              Dbm dbm=new Dbm();
            String cmd="select * from faculty  ";
            ResultSet rs=dbm.dql(cmd);
            int count=1;
            out.print("<table class='table table-bordered table-hover'> <tr style="+
            "'background-color:#9D9580 ; '><th>SN</th><th>Name</th><th>Picture</th><th>"+
            " Qualifications</th><th>Experience</th><th>Faculty</th><th>Designation</th></tr>");
            
            while(rs.next())
            {
            	out.print("<tr><td>"+count+"</td><td>"+rs.getString(2)+"</td><td><img src='."+rs.getString(7)+"' height='50px' width='50px' /></td><td>"+rs.getString(3)+
            "</td><td>"+rs.getString(4)+"</td><td>"+rs.getString(5)+"</td><td>"+rs.getString(6)+"</td></tr>");
            	count++;
            }
              out.print("</table>");
            %>
            </div>
            <div class="col-sm-2"></div>
           
           
           
        </div>
	
	
	</div>
	<%@ include file="common-pages/footer.jsp" %>
	</div>
  </body>

</html>