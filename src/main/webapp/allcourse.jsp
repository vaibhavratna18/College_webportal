<%@page import="common.Dbm"%>
<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
  <head>
    <title>Course Management </title>
	<%@ include file="common-pages/links.jsp" %>
	
  </head>
  <body>
    <div id="outer" class="container-fluid">
	<%@ include file="common-pages/header.jsp" %>
	<%@ include file="common-pages/menu.jsp" %>
	
	
		<div id="main" class="row"   style="padding: 1.5% 10% 1.5% 10% ;min-height:500px; ;background-color:#CACFD2;">
	<h1 class="page-heading" ><u><b><i>Courses</i></b></u> &nbsp;<span class="fas fa-desktop"></span></h1>

<%
              Dbm dbm=new Dbm();
            String cmd="select * from course order by datetime desc";
            ResultSet rs=dbm.dql(cmd);
            int count=1;
            out.print("<table class='table table-bordered table-hover'> <tr style="+
            "'background-color:#A6ACAF; '><th>SN</th><th>Course Name</th><th>Duration</th>"+
            "<td>Fees</td><td>Discription</td><td>Intake</td>"+
            "</tr>");
            
            while(rs.next())
            {
            	out.print("<tr><td>"+count+"</td><td>"+rs.getString(2)+"</td><td>"
            +rs.getString(3)+"</td><td>"+rs.getString(4)+"</td><td>"+
            rs.getString(5)+"</td>"+"<td>"+rs.getString(6)+
            "</td></tr>");
            	count++;
            }
              out.print("</table>");
            %>
           

	</div>
	<%@ include file="common-pages/footer.jsp" %>
	</div>
  </body>

</html>