<%@page import="common.Dbm"%>
<%
  String id=request.getParameter("id");
  Dbm dbm=new Dbm();
  String cmd="delete from faculty where id='"+id+"'";
  Boolean status= dbm.dml(cmd);
   if(status)
   {
	   out.print("<script>alert('Member deleted successfully.'); "+
   "window.location.href='member.jsp'</script>");
   }
   else
   {
	   out.print("<script>alert('Sorry, unable to delete member,'); window.location.href='addmember.jsp'</script>");   
   }
%>