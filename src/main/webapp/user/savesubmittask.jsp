<%@page import="common.Cryptography" %>
<%@page import="com.oreilly.servlet.MultipartRequest" %>
<%@page import="common.*"%>
<%@page import="java.io.*" %>
<%@page import="java.net.*" %>
<%
String result="";
String savepath="/files/student-task/";
String filepath= request.getRealPath(savepath);
RenameFile rf=new RenameFile();
rf.createDir(filepath);
MultipartRequest mr =new MultipartRequest(request,filepath,20000000,rf);
String uptask =mr.getParameter("uptask");
String uptopic =mr.getParameter("uptopic");
String name =mr.getParameter("name");

Dbm dbm= new Dbm();
String cmd="insert into student_task (name,task,topic,filename)"+
" values('"+name+"','"+uptask+"','"+uptopic+"','"+savepath+rf.MyFileName+"')";
boolean status=dbm.dml(cmd);	    
if(status){
	String msg="Task submitted  successfully .";
	out.print("<script> alert('"+msg+"');window.location.href='submittask.jsp';</script>");
}
else
{
	String msg="Sorry unable to submit task, please try again.";
	out.print("<script> alert('"+msg+"'); window.location.href='submittask.jsp';</script>");
}
%>