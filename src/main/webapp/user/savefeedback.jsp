<%@page import="common.Mailer"%>
<%@page import="common.Dbm"%>
<%
  String feedmsg=request.getParameter("feedmsg");
  String rating=request.getParameter("rating");	
  Dbm dbm=new Dbm();
  String cmd="insert into feedback (email,rating,message) values('"+session.getAttribute("uid")+"','"+rating+"','"+feedmsg+"')";
  
  Mailer.send((String)session.getAttribute("uid"),"ThankYou mail","Thankyou for your valuable Feedback" );
  
  Boolean status= dbm.dml(cmd);
   if(status)
   {
	   out.print("<script>alert('Feedback send successfully.'); "+
   "window.location.href='feedback.jsp'</script>");
   }
   else
   {
	   out.print("<script>alert('Sorry, unable to send Feedback,"+
   " please try again later.'); window.location.href='feedback.jsp'</script>");
	   
   }
  
%>