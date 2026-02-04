<%@page import="java.util.Random"%>
<%@page import="common.Mailer"%>
<%@page import="java.sql.ResultSet" %>
<%@page import="common.Cryptography" %>
<%@page import="common.Dbm" %>
<%   
String otp=request.getParameter("otp");
String email=request.getParameter("email");
String utype=request.getParameter("utype");
 if(otp.equals(session.getAttribute("otp")))
 {	
	session.setAttribute("otpstatus", true);
	out.print("<script> alert('OTP verified successfully, please create new password.');"+
 " window.location.href='createpassword.jsp?email="+email+"&utype="+utype+"';</script>"); 	
 }
 else
 {
 	out.print("<script> alert('Invalid OTP, "
+"please try again later.'); window.location.href='signup.jsp';</script>");  
 }
%>