<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<html>

<head>
  
    <title>Change password </title>
  <%@ include file="common/links.jsp" %>
  
  
</head>
      
      
<body>
    <div class="container-fluid">
        <%@ include file="common/header.jsp" %>
        
        <!--Main Body Start  -->
        
         
         
         
         
        <div class="row" style="min-height: 600px;">
        
         <div class="col-sm-2"></div>
         
        
        
        
        
           
            <div class="col-sm-8">
            <h1 style="text-align: center; margin:2.5% 0 2.5% 0;"> Enquiry Management </h1>
            
            <%
              Dbm dbm=new Dbm();
            String cmd="select * from enquiry order by enquiry_dt desc";
            ResultSet rs=dbm.dql(cmd);
            int count=1;
            out.print("<table class='table table-bordered table-hover'> <tr style='background-color:gray; '><th>SN</th><th>Name</th><th>Email</th><th>Contact number</th><th>Message</th><th>Date time</th></tr>");
            
            while(rs.next())
            {
            	out.print("<tr><td>"+count+"</td><td>"+rs.getString(2)+"</td><td>"+rs.getString(3)+"</td><td>"+rs.getString(4)+"</td><td>"+rs.getString(5)+"</td><td>"+rs.getString(6)+"</td></tr>");
            	
            	count++;
            }
              out.print("</table>");
            
            %>
            
            </div>
            <div class="col-sm-2"></div>
           
           
           
        </div>
        
        <!-- Feedback form -->
        
        <div class="row" style="min-height:600px;">
          <div class="col-sm-4"></div>
          <div class="col-sm-4">
          <h1 class="text-center text-blue"> Feedback</h1>
           <h4 class="text-center text-blue"> Please give your  valuable feedback </h4>
           
          
            <div class="row" style="margin:75px 0 ;">
            
            
            
              <div class="col-sm-12" id="feedbox">
              
              
              <form method="post" action="" style="border-radius="">
              
                <input type="text" name="feedtopic" class="form-control" id="feedtopic" placeholder="Topic/title of the feedback" style="margin:30px 0;" />
                 
                 <textarea class="form-control" rows="7" id="feedmsg" name="feedmsg" placeholder="Type your feedback here....." style="resize:none; margin:30px 0;"></textarea>
                 
                 <button type="submit"  style="margin:30px 0;" class="btn btn-success btn-block">Save feedback
                 
                 </button>
              </form>
                
              </div>
            
            </div>
          
          </div>
          <div class="col-sm-4"></div>
        </div>
        
        
        
        
        
        <!--Main Body End  -->
        
      <%@ include file="common/footer.jsp" %>
</body>

</html>