<%@  include file ="head.jsp" %>
<div class="container-fluid  mt-4">
<div class="row">  
  <div class="col-md-4"></div>
  <div class="col-md-4">
  <div class="card p-4">
  <form action ="admin_login_action.jsp">
  <div class="mt-2">
  <div class="text-center text-dark h2">Admin Login</div>
   <input type ="text" name ="userName" class = "form-control" placeholder= " Enter User Name">
    </div> 
    <div class="mt-2">
     <input type ="password" name ="password"  class = "form-control" placeholder = "Enter password">
   </div>
   <div class ="mt-2">  
   <input type="submit" value="login" class="btn btn-primary  w-100" >
 </div>
 </div> 
 </div>
 </form>
<div class="col-md-4"></div>
</div>
</div>   
