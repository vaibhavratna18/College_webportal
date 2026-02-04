<%@page import="common.Cryptography" %>
<%@page import="com.oreilly.servlet.MultipartRequest" %>
<%@page import="common.*"%>
<%@page import="java.io.*" %>
<%@page import="java.net.*" %>
<%
String result="";
String savepath="/files/members/";
String filepath= request.getRealPath(savepath);
RenameFile rf=new RenameFile();
rf.createDir(filepath);
MultipartRequest mr =new MultipartRequest(request,filepath,20000000,rf);
String name =mr.getParameter("name");
String qualification =mr.getParameter("qualification");
String experience =mr.getParameter("experience");
String faculty =mr.getParameter("faculty");
String designation =mr.getParameter("designation");


Dbm dbm= new Dbm();
String cmd="insert into faculty (name,qualification,experience,faculty,designation,picture)"+
" values('"+name+"','"+qualification+"','"+experience+"','"+faculty+"','"+designation+"','"+savepath+rf.MyFileName+"')";
boolean status=dbm.dml(cmd);	    
if(status){
	String msg="Member added successfully .";
	out.print("<script> alert('"+msg+"');window.location.href='addmember.jsp';</script>");
}
else
{
	String msg="Sorry unable to Member, please try again.";
	out.print("<script> alert('"+msg+"'); window.location.href='addmember.jsp';</script>");
}
%>