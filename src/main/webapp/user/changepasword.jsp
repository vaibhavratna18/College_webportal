<html>

<head>

    <title>Change password</title>
  <%@ include file="common/links.jsp" %>
  
  <style>
    .form-control
    {
        margin: 30px 0px;
    }
</style>
</head>

<body>
    <div class="container-fluid">
        <%@ include file="common/header.jsp" %>
        
        <!--Main Body Start  -->
     
     
             <!-- Main Body -->

        <div class="row" style="min-height:500px;margin: 25px;" >
            <div class="col-sm-4"></div>
            <div class="col-sm-4">
                <div class="row " style="background-color:#976C26; border-radius:25px;">
                    <!-- Change Password Box -->
                    <div class="col-sm-12" id="changebox">
                        <h1 class="text-center text-white ">Change Password</h1>
                        <!-- Old Password -->
                        <form method="post" action="chnagepass.jsp" >
                            <input type="password" placeholder="Old Password" name="oldpass" class="form-control" id="oldpass" />
                            
                            <!-- New Password -->
                            <input type="password" placeholder="New Password" name="newpass" class="form-control" id="newpass" />
                            <!-- Confirm Password -->
                            
                            <input type="password" placeholder="Confirm New Password" name="confpass" class="form-control" id="confpass" />
                            
                            <button class="btn btn-success btn-block" type="submit">Change Password</button>
                        </form>
                        </div>
                        <!-- Change Password Box -->
                    </div>
                </div>
                <div class="col-sm-4"></div>
        </div>

        <!-- Main Body -->
     
     
     
        <!--Main Body End  -->
        
      <%@ include file="common/footer.jsp" %>
</body>

</html>