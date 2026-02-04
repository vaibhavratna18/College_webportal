<%@page import="common.Cryptography" %>
<%@page import="com.oreilly.servlet.MultipartRequest" %>
<%@page import="common.*"%>
<%@page import="java.io.*" %>
<%@page import="java.net.*" %>
<%
String result="";
String filepath= request.getRealPath("//imgs//profile-picture//");
RenameFile rf=new RenameFile();
rf.createDir(filepath);
MultipartRequest mr =new MultipartRequest(request,filepath,20000000,rf);
String name =mr.getParameter("name");
String gender =mr.getParameter("gender");
String course =mr.getParameter("course");
String add =mr.getParameter("address");
String mobno =mr.getParameter("mobno");
Dbm dbm= new Dbm();
String reg_cmd="";
if(rf.MyFileName==null)
{
	reg_cmd="update student_master set name='"+name+"',gender='"+gender+
"',course='"+course+"',mobileno='"+mobno+"',address='"+add+"' where emailid='"
	+session.getAttribute("uid")+"'";
}else{
	reg_cmd="update student_master set name='"+name+"',gender='"+gender+
"',course='"+course+"',mobileno='"+mobno+"',address='"+add+"',picname='"+rf.MyFileName+"'";
}
boolean status=dbm.dml(reg_cmd);	    
if(status ){
	String msg="Profile updated successfully.";
	out.print("<script> alert('"+msg+"');window.location.href='profile.jsp';</script>");
}
else
{
	String msg="Unable to update profile, please try again.";
	out.print("<script> alert('"+msg+"'); window.location.href='profile.jsp';</script>");
}
%>