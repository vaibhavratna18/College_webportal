<html>
  <head>
    <title>Log in</title>
	<%@ include file="common-pages/links.jsp" %>
	  
</head>
  <body >
    <div id="outer" class="container-fluid" >
	<%@ include file="common-pages/header.jsp" %>
	<%@ include file="common-pages/menu.jsp" %>
	
	
	<div id="main" class="row"  style="min-height:500px;padding:25px;">
	 <div class="col-sm-12 text-center h1 page-heading" style=""><b><u>Log In</u></b> &nbsp;<span class="fas fa-pencil"></span> </div>
	 <div class="col-sm-2"> </div>
	 <div class="col-sm-8">
	 <div class="row">
	   <div class="col-sm-12 " style="padding:30px; border-radius:7px; min-height:350px; background-color:#E5E8E8;" >
	   <div class="col-sm-12 text-center" style="margin-bottom:20px;" >
	   
	   <img src="imgs/magiclogo1.png" width="30%" height="40%" style=" border-radius: 50%;"/>
	   
	   </div>
	   <form action="validateLogin.jsp" method="post">
	     
		 
		 <div class="row">
	   <div class="col-sm-3" style="padding-top:9px; font-size:16px;">User Type:- </div>
	   <div class="col-sm-9">
	  <select name="utype" id="usertype" class="form-control">
	   <option value="">----Select User type--- </option>
	   <option value="student"> Student </option>
	   <option value="admin"> Admin </option>
	    </select>
          
	   </div>
	   
	   </div>
		<div class="row" style="margin-top:20px;">
		   <div class="col-sm-3" style="padding-top:9px; font-size:16px;">User Email Id:-</div>
		<div class="col-sm-9">
		
		<input type="text"  name="uemail" class="form-control" placeholder="abc123@gmail.com" />
		 
		</div>
		</div>
		
		<div class="row" style="margin-top:20px;">
		   <div class="col-sm-3" style="padding-top:9px; font-size:16px;">User Password:-</div>
		<div class="col-sm-9">
		
		<input type="password" name="upwd" class="form-control" placeholder="Kss@987" />
		
		</div>
		</div>
		 
		 <div class="row" style="margin-top:20px;">

          <div class="col-sm-3"></div>
		  <div class="col-sm-9"  style="padding-top:9px; font-size:16px; color:black;">
		  
		  <input type="submit"  class="btn btn-block "   />
		  </div>
		  
		 </div>		 
		 
		 <div class="row"style="margin-top:20px;">
		 
		 <div class="col-sm-3"></div>
		 <div class="col-sm-9" style="color:white;">
		 <div class="col-sm-5">
		 
		 <a style="color:#ACA38B; text-decoration:none; " href="forgetpassword.jsp">
		 <b> Forgot password ?</b></a>
		 
		 </div>
		
		  <div class="col-sm-4" style="color:#ACA38B;">
		 <b> new user :-</b> &nbsp;&nbsp;<a style="color:white; text-decoration:none; color:#ACA38B; " href="registration.jsp"><b> Sign up</b> </a>
		 </div>	    
		 </div>
	
		 </div>
		 
		 
	   </form>
	   </div>
	 </div>
	 </div>
	 <div class="col-sm-2"></div>
	</div>
	<%@ include file="common-pages/footer.jsp" %>
	</div>
  </body>

</html>