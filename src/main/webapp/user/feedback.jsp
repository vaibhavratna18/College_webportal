<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<html>

<head>
  
    <title>Feedback</title>
  <%@ include file="common/links.jsp" %>
  
  
  
  <style>
	
.star-rating {
   margin: 25px 0 0px;
  font-size: 0;
  white-space: nowrap;
  display: inline-block;
  width: 175px;
  height: 35px;
  overflow: hidden;
  position: relative;
  background: url('data:image/svg+xml;base64,PHN2ZyB2ZXJzaW9uPSIxLjEiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyIgeG1sbnM6eGxpbms9Imh0dHA6Ly93d3cudzMub3JnLzE5OTkveGxpbmsiIHg9IjBweCIgeT0iMHB4IiB3aWR0aD0iMjBweCIgaGVpZ2h0PSIyMHB4IiB2aWV3Qm94PSIwIDAgMjAgMjAiIGVuYWJsZS1iYWNrZ3JvdW5kPSJuZXcgMCAwIDIwIDIwIiB4bWw6c3BhY2U9InByZXNlcnZlIj48cG9seWdvbiBmaWxsPSIjREREREREIiBwb2ludHM9IjEwLDAgMTMuMDksNi41ODMgMjAsNy42MzkgMTUsMTIuNzY0IDE2LjE4LDIwIDEwLDE2LjU4MyAzLjgyLDIwIDUsMTIuNzY0IDAsNy42MzkgNi45MSw2LjU4MyAiLz48L3N2Zz4=');
  background-size: contain;
}
.star-rating i {
  opacity: 0;
  position: absolute;
  left: 0;
  top: 0;
  height: 100%;
  width: 20%;
  z-index: 1;
  background: url('data:image/svg+xml;base64,PHN2ZyB2ZXJzaW9uPSIxLjEiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyIgeG1sbnM6eGxpbms9Imh0dHA6Ly93d3cudzMub3JnLzE5OTkveGxpbmsiIHg9IjBweCIgeT0iMHB4IiB3aWR0aD0iMjBweCIgaGVpZ2h0PSIyMHB4IiB2aWV3Qm94PSIwIDAgMjAgMjAiIGVuYWJsZS1iYWNrZ3JvdW5kPSJuZXcgMCAwIDIwIDIwIiB4bWw6c3BhY2U9InByZXNlcnZlIj48cG9seWdvbiBmaWxsPSIjRkZERjg4IiBwb2ludHM9IjEwLDAgMTMuMDksNi41ODMgMjAsNy42MzkgMTUsMTIuNzY0IDE2LjE4LDIwIDEwLDE2LjU4MyAzLjgyLDIwIDUsMTIuNzY0IDAsNy42MzkgNi45MSw2LjU4MyAiLz48L3N2Zz4=');
  background-size: contain;
}
.star-rating input {
  -moz-appearance: none;
  -webkit-appearance: none;
  opacity: 0;
  display: inline-block;
  width: 20%;
  height: 100%;
  margin: 0;
  padding: 0;
  z-index: 2;
  position: relative;
}
.star-rating input:hover + i,
.star-rating input:checked + i {
  opacity: 1;
}
.star-rating i ~ i {
  width: 40%;
}
.star-rating i ~ i ~ i {
  width: 60%;
}
.star-rating i ~ i ~ i ~ i {
  width: 80%;
}
.star-rating i ~ i ~ i ~ i ~ i {
  width: 100%;
}

	</style>
  
  
  
</head>
      
      
<body>
    <div class="container-fluid">
        <%@ include file="common/header.jsp" %>
        
        <!--Main Body Start  -->
        
         
         
         
         
       
           
           
       
        <!-- Feedback form -->
        
        <div class="row" style="min-height:600px;">
          <div class="col-sm-4"></div>
          <div class="col-sm-4">
           <h1 class="text-center text-blue "> Feedback </h1>
           <h4 class="text-center text-blue "> Please give your valuable feedback.. </h4>
           
          
            <div class="row" style="margin:75px 0 ;">
            
            
            
              <div class="col-sm-12" id="feedbox" style="background-color:#976C26; border-radius:25px;">

              <form method="post" action="savefeedback.jsp" style="border-radius:40px; ">
              
                
                 
           <center>    
          <span class="star-rating">
                   <input type="radio" name="rating" value="1"><i></i>
                   <input type="radio" name="rating" value="2"><i></i>
                   <input type="radio" name="rating" value="3"><i></i>
                   <input type="radio" name="rating" value="4"><i></i>
                   <input type="radio" name="rating" value="5"><i></i>
          </span>
                 
           </center>      
                 <textarea class="form-control" rows="7" id="feedmsg" name="feedmsg" placeholder="Type your feedback here....." style="resize:none; margin:30px 0;"></textarea>
                 
                 <input type="submit"  value="Save" style="margin:30px 0;" class="form-control" />                 
                 
              </form>
                
              </div>
            
            </div>
          
          </div>
          <div class="col-sm-4"></div>
        </div>
        
        
        </div>
        </div>
        
        <!--Main Body End  -->
        
      <%@ include file="common/footer.jsp" %>
</body>

</html>