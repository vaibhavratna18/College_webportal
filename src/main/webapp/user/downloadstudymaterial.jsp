<%@page import="javax.naming.spi.DirStateFactory.Result"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<html>

<head>
  
    <title>Study-Material</title>
  <%@ include file="common/links.jsp" %>
  
  
</head>
      
      
<body>
    <div class="container-fluid">
        <%@ include file="common/header.jsp" %>
        
        <!--Main Body Start  -->
        
         
         
         
         
        <div class="row" style="min-height: 600px;">
        
         <div class="col-sm-2"></div>
         
        
        
        
        
           
            <div class="col-sm-8">
            <h1 style="text-align: center; margin:2.5% 0 2.5% 0;"> Study Material Download </h1>
            
            <%
             Dbm dm=new Dbm();
            String cm="select * from study_material ";
            ResultSet r1=dm.dql(cm);
            out.print("<table class='table table-bordered table-hover table-responsive' style='width:80%;'> "+
            "<tr style='background:#957239; color:white;'><th>S.N.</th><th>Subject</th><th>Topic</th>"+
            "<th>Description</th><th>Date-Time</th><th>Download</th></tr>");
            
            int count=1;
            while(r1.next()){
            
              out.print("<tr style='background:#95A5A6;'><td>"+count+"</td><td>"+r1.getString(2)+"</td>"+
              "<td>"+r1.getString(3)+"</td><td>"+r1.getString(4)+"</td><td>"+r1.getString(6)+"</td>"+
            		  "<td><a href='"+"../"+r1.getString(5)+"' download>Download</a></td></tr>");
              
              count++;
            }
            out.print("</table>");
            
            %>
            
           
            </div>
            <div class="col-sm-2"></div>
           
           
           
        </div>
        
        <!-- Feedback form -->
     
        
        <!--Main Body End  -->
        
      <%@ include file="common/footer.jsp" %>
</body>

</html>