<%@page import="java.sql.ResultSet"%>
<%@page import="common.Dbm"%>
<html>

<head>

    <title>Send email </title>
  <%@ include file="common/links.jsp" %>
</head>
      
      
<body>
    <div class="container-fluid">
        <%@ include file="common/header.jsp" %>
        
        <!--Main Body Start  -->
        <div class="row" style="min-height: 600px;">
            <div class="col-sm-2"></div>
            <div class="col-sm-8">
            
              <h1 class="text-center text-primary" style="margin-top:30px; margin-bottom:30px; "><b>Upload Certificate<b></h1>
                <div class="row" style="width:60%; margin-left:165px; bg-color:gray;">
                    <div class="col-sm-12 " id="uploadbox" style="background-color:#7D6608;">
                        <form action="#" method="post" enctype="multipart/form-data">
						 
						 <!-- student id -->
                           <select class="form-control" name="studentid" id="studentid" style="margin-bottom:20px;">
                           
                             <option> Student-I'd </option>
                             <option> 1 </option>
                             <option> 2 </option>
                             <option> 3 </option>
                             <option> 4 </option>
                           </select>
						 
                            <!-- Title -->
                            <input type="text" name="uptpoic" id="uptopic" placeholder="Title" class="form-control" style="margin-bottom:20px;" />
					
                            <!-- Description -->
                            <textarea class="form-control" placeholder="Description of Certificate....." rows="5" style="resize: none;" name="uodesc" id="updesc" style="margin-bottom:20px;" ></textarea>
                            <div class="form-control"style="background-color:; margin-bottom:20px; margin-top:20px;">
                                 <input type="file" name="upfile" id="upfile"   />
                            </div>
                            <button type="submit" class="btn btn-block btn-success" style="margin-top:50px;" >Upload Certificate </button>
                        </form>
                        </div>
                </div>
           
            
            </div>
            <div class="col-sm-2"></div>
           
           
           
        </div>
        <!--Main Body End  -->
        
      <%@ include file="common/footer.jsp" %>
</body>

</html>