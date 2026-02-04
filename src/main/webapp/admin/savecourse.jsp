<%@page import="common.Dbm"%>
<%
  String course=request.getParameter("course");
  String duration=request.getParameter("duration");
  String fees=request.getParameter("fees");
  String discription=request.getParameter("discription");
  String intake=request.getParameter("intake");
  Dbm dbm=new Dbm();
  String cmd="insert into course (course,duration,fees,discription,intake) values('"
  +course+"','"+duration+"','"+fees+"','"+discription+"','"+intake+"')";
  Boolean status= dbm.dml(cmd);
   if(status)
   {
	   out.print("<script>alert('Course added successfully.'); "+
   "window.location.href='addcourse.jsp'</script>");
   }
   else
   {
	   out.print("<script>alert('Sorry, unable to add course,"+
   " please try again later.'); window.location.href='addcourse.jsp'</script>");
	   
   }
  
%>