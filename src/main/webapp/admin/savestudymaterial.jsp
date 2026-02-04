<%@page import="common.Cryptography" %>
<%@page import="com.oreilly.servlet.MultipartRequest" %>
<%@page import="common.*"%>
<%@page import="java.io.*" %>
<%@page import="java.net.*" %>
<%
String result="";
String savepath="/files/study-material/";
String filepath= request.getRealPath(savepath);
RenameFile rf=new RenameFile();
rf.createDir(filepath);
MultipartRequest mr =new MultipartRequest(request,filepath,20000000,rf);
String upsubject =mr.getParameter("upsubject");
String uptopic =mr.getParameter("uptopic");
String updesc =mr.getParameter("updesc");
Dbm dbm= new Dbm();
String cmd="insert into study_material (subject,topic,discription,filename)"+
" values('"+upsubject+"','"+uptopic+"','"+updesc+"','"+savepath+rf.MyFileName+"')";
boolean status=dbm.dml(cmd);	    
if(status){
	String msg="Study material uploded successfully successfully.";
	out.print("<script> alert('"+msg+"');window.location.href='astudymaterial.jsp';</script>");
}
else
{
	String msg="Sorry unable to upload study material, please try again.";
	out.print("<script> alert('"+msg+"'); window.location.href='astudymaterial.jsp';</script>");
}
%>