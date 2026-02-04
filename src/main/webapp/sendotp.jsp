<%@page import="java.util.Random"%>
<%@page import="common.Mailer"%>
<%@page import="java.sql.ResultSet" %>
<%@page import="common.Cryptography" %>
<%@page import="common.Dbm" %>
<%   
String utype=request.getParameter("utype");
String uemail=request.getParameter("uemail");
Dbm dbm=new Dbm();
String cmd="select * from login where userid='"+uemail+"'and usertype='"+utype+"'";
ResultSet rs=dbm.dql(cmd);
 int count=0;
  while(rs.next())
  {
	  count++;  
  }
  
 if(count==1)
 {
	Random r=new Random();
	int a=r.nextInt(10);
	int b=r.nextInt(10);
	int c1=r.nextInt(10);
	int d=r.nextInt(10);
	String otp=""+a+b+c1+d;
	String subject="Forgot Password";
	String txt="You One Time Password is "+otp+
	" for reset password. Regards:- Sanskar Group of Institutions.";
	session.setAttribute("otp", otp);
	Mailer.send(uemail, subject, txt);
out.print("<script> alert('OTP send successfully on your email "+
uemail+", please verify OTP.'); window.location.href='verifyotp.jsp?email="
+uemail+"&utype="+utype+"';</script>"); 	
 }
 else
 {
	out.print("<script> alert('Invalid user type or userid, "
+"please try again later.'); window.location.href='signup.jsp';</script>");  
 }
%>