<%@  include file ="head.jsp" %>
<div class= "container-fluid mt-4">
<div class="row">
<div class="col-md-4"></div>
<div class="col-md-4">
<div class="card mt-4 p-4" >
<div class=" h2 text-dark text-center">Seller Login</div>
<form action ="seller_login_action.jsp"method="post">
  
   <div class=mt-2>
    <input type="email" name="email" class= "form-control"  placeholder="Enter emailId"></input>
   </div>
    <div class=mt-2>
     <input type="password" name="password" class= "form-control"  placeholder="Enter password"></input>
    </div>
    <div class=mt-2>
     <input type="submit" value="login" class= "form-control btn btn-primary"  >
    </div>
</form> 
<div class="text-center">
<a href="seller_registration.jsp" class="mt-5 ">New Seller? Register here</a> 
    </div> 
     </div>
     </div>
     <div class="col-md-4"></div>
     </div>
  </div>
  </div>