<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<html>
  <head>
    <title>College project Index</title>
	<%@ include file="common-pages/links.jsp" %>
	
	<style>
	#btnenq
	{
	  position:fixed;
	  top:140px;
	  left:5px;
	  background-color:#A07605;
	  color:white;
	  writing-mode:;
	}
	</style>
	
  </head>
  <body>
    <div id="outer" class="container-fluid">
    
	<%@ include file="common-pages/header.jsp" %>
	
	<%@ include file="common-pages/menu.jsp" %>
	
	
	<div id="slider" class="row" >
	<div id="myCarousel" class="carousel slide" data-ride="carousel">
  <!-- Indicators -->
  <ol class="carousel-indicators">
    <li data-target="#myCarousel" data-slide-to="0" class="active"></li>
    <li data-target="#myCarousel" data-slide-to="1"></li>
    <li data-target="#myCarousel" data-slide-to="2"></li>
	<li data-target="#myCarousel" data-slide-to="3"></li>
  </ol>

  <!-- Wrapper for slides -->
  <div class="carousel-inner">
    <div class="item active">
      <img src="imgs/slider/bay2.jpg" alt="Chania">
      <div class="carousel-caption">
        <h3>Our College</h3>
        <p>SGI campus</p>
      </div>
    </div>

    <div class="item">
      <img src="imgs/slider/best2.jpg"alt="Chicago">
      <div class="carousel-caption">
        <h3>Hall</h3>
        <p>Exam and seminar hall</p>
      </div>
    </div>

    <div class="item">
      <img src="imgs/slider/bay1.jpg" alt="New York">
      <div class="carousel-caption">
        <h3>Our Library</h3>
        <p>The Ocean of Knowledge</p>
      </div>
    </div>
	<div class="item">
      <img src="imgs/slider/best4.jpg" alt="New York">
      <div class="carousel-caption">
        <h3>Skills</h3>
        <p>Skills based Degree </p>
      </div>
    </div>
  </div>
   
  <!-- Left and right controls -->
  <a class="left carousel-control" href="#myCarousel" data-slide="prev">
    <span class="glyphicon glyphicon-chevron-left"></span>
    <span class="sr-only">Previous</span>
  </a>
  <a class="right carousel-control" href="#myCarousel" data-slide="next">
    <span class="glyphicon glyphicon-chevron-right"></span>
    <span class="sr-only">Next</span>
  </a>
</div>
	</div>
	
	<div class="row" style="padding-top: 5px;padding-bottom: 5px; background:#BFC9CA ; margin-top:10px; ">
	
	<%
            Dbm dbm=new Dbm();
            String cmd="select * from notification order by notification_dt desc";
            ResultSet rs=dbm.dql(cmd);
            out.print("<marquee onmouseover='stop()' onmouseout='start()' >");
            while(rs.next())
            {
            	out.print("<img src='imgs/star.png' height=35px;/>"+
            " <a style='text-decoration:none;color black; font-size:20px;' "+
            	"href='"+rs.getString(4)+"'>"+rs.getString(2)+
            	"</a>  &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ");
            }
            out.print("</marquee >");              
            %>
	
	</div>
	
	<div id="main" class="row"  style="min-height:500px; background-color:#F2F3F4 ;'">
	<!-- Button to Open the Modal -->
<button type="button" id="btnenq" class="btn "  style="background-color:#CB9B4C;" data-toggle="modal" data-target="#myModal">
Enquiry
</button>

<!-- The Modal -->	
<div class="modal" id="myModal">
  <div class="modal-dialog">
    <div class="modal-content">

      <!-- Modal Header -->
      <div class="modal-header">
        <h2 class="modal-title"style="text-align:center;"><b><i><u>Enquiry</u></i></b></h2>
        <p id="presult"></p>
        <button type="button" class="close" data-dismiss="modal">&times;</button>
      </div>

      <!-- Modal body -->
      <div class="modal-body">
	  <label>Name</label>
       <input type="text"  placeholder="Enter name" id="enqname" name="Name" class="form-control"/>
	   
	   <label>Email </label>
       <input type="email"  placeholder="Enter email" id="enqemail" name="Email" class="form-control"/>
	   
	   <label>Mobile no.</label>
       <input type="number"  placeholder="Enter Mobile no." id="enqmob" name="MobNo" class="form-control"/>
	   
	   <label>Message</label>
       <textarea placeholder="Your message...." id="enqmsg" name="Message" class="form-control" rows="5" style="resize:none;"></textarea>	   
      </div>
       
      <!-- Modal footer -->
      <div class="modal-footer">
	  <button class="btn " id="btnsendenq">Send Enquiry </button>
        <button id="btnclose" type="button" class="btn " data-dismiss="modal">Close</button>
      </div>

    </div>
  </div>
</div>
	<p class="para" style="margin-top:50px;">
	<h2  class="page-heading"><u><i><b>Our Mission<b></i></u></h2>
	<ul class="listed" style="text-align:justify;">
<h4 style="font-weight:bold;">The University core values include a commitment to:</h4>
  
  <li>The highest standards of excellence in teaching, research, creative expression and service to the community;</li>
   <li>Advanced learning as a humanising social practice rather than as a competitive exercise;</li>
   <li>Regarding the production and dissemination of knowledge as inseparable goals;</li>
   <li>Upholding the principle that the culture of reason and learning is indivisible from a concern for the world beyond the campus;</li>
   <li>Maintaining principles of democratic governance and intellectual and institutional freedom;</li>
   <li>Abiding by principles that do not discriminate on the basis of religion, race, caste, gender and economic status.</li>
   
    </ul>
	</p>
	<p class="para">
	<h2 class="page-heading"><u><i><b>Our Vision<b></i> </u></h2>
	 <ul class="listed" style="text-align:justify; padding-right:30px;">
	 <h4 style="font-weight:bold;">
	 To be known globally for value based education, research, creativity and innovation.
	 </h4>
	 
	<li>SGI Institute aims to transform the way people think by teaching them problem solving, leadership and teamwork skills, and the value of commitment to quality,<br> ethical behavior, and respect for others. <br></li><li>We want every member of our university to enjoy diverse opportunities for intellectual, personal and professional growth. Learning and working at SGI Institute will<br> foster quick, well-rounded minds, well-equipped to succeed in our fast-changing world.</li>
	
	</p>
	</ul>
	</div>
	<%@ include file="common-pages/footer.jsp" %>
	</div>
  </body>

</html>

<script>

  $(document).ready(function(){
	  $("#btnsendenq").click(function(){
		 var name = $("#enqname").val().trim();
		 var email = $("#enqemail").val().trim();
		 var mob = $("#enqmob").val().trim();
		 var message = $("#enqmsg").val().trim();
		 var obj={Name:name,Email:email,MobNo:mob,Message:message};
		 $.ajax({
			 type:"POST",
			 url:"saveenquiry.jsp",
			 data: obj,
			 success: function (result){
				 alert(result);
				// $("#enqname").val="a";
				 window.location.href='/College_project/';
				 if(result.trim()=="SUCCESS")
					 {
					   $("#presult").fadeIn(100).text("Your enquiry saved successfully.")
					   .fadeOut(6000,function(){
						   $("#btnclose").trigger("click")
					   }); 
					   ;
					   
					 }
				 else 
					 {
					 $("#presult").fadeIn(100).text("Sorry! unable to save your enquiry.").
					   fadeOut(6000);
					 }
			 }
		 });
	  }); 
  });
</script>

