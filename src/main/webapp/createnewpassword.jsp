<%@page import="java.util.Random"%>
<%@page import="common.Mailer"%>
<%@page import="java.sql.ResultSet" %>
<%@page import="common.Cryptography" %>
<%@page import="common.Dbm" %>
<%   
String pwd=request.getParameter("pwd");
String utype=request.getParameter("utype");
String uemail=request.getParameter("email");
if(session.getAttribute("otpstatus").equals(true)){
	Dbm dbm=new Dbm();
	Cryptography c =new Cryptography();
	String cmd="update login  set pass='"+c.EncryptMyData(pwd)+
			"' where userid='"+uemail+"'and usertype='"+utype+"'";
	out.print(cmd);
	Boolean status=dbm.dml(cmd);  
	 if(status)
	 {
 out.print("<script> alert('Password created successfully."
 +"'); window.location.href='signup.jsp';</script>"); 	
 	 }
	 else
	 {
out.print("<script> alert('Unable to create password, "
+"please try again later.'); window.location.href='signup.jsp';</script>");  
	 }
}else{
	out.print("<script> alert('Unouthrised Access.'); "+
"window.location.href='signup.jsp';</script>");  
}

%>