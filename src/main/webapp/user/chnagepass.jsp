<%@page import="common.Cryptography"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<%
  String oldpass=request.getParameter("oldpass");
  String newpass=request.getParameter("newpass");
  Dbm dbm=new Dbm();
  Cryptography c=new Cryptography();
  String cmd="select * from login where userid='"
  +session.getAttribute("uid")+"' and pass='"+c.EncryptMyData(oldpass)+
  "' and usertype='student'";
  ResultSet r=dbm.dql(cmd);
  int count=0;
  while(r.next())
  {
	  count++;
  }
  if(count==1){
	  String query="update login set pass='"+c.EncryptMyData(newpass)+"' where userid='"
			  +session.getAttribute("uid")+"' and pass='"+c.EncryptMyData(oldpass)+
			  "' and usertype='student'";
	  Boolean status= dbm.dml(query);
	   if(status)
	   {
		   out.print("<script>alert('Password changed successfully.'); "+
	   "window.location.href='changepasword.jsp'</script>");
	   }
	   else
	   {
	   out.print("<script>alert('Sorry, unable to change password,"+
	   " please try again later.'); "+
		"window.location.href='changepasword.jsp'</script>");  
	 }
	  
  }else{
	  out.print("<script>alert('Invalid current password, please try again.');"+
  " window.location.href='changepasword.jsp'</script>");
				  
  }
  
%>