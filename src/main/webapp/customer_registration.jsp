<%@  include file ="head.jsp" %>
<div class="container-fluid mt-4">
  <div class="row">
    <div class="col-4"></div>
     <div class="col-4">
      <div class="card p-4 mt-5">
      <div class="text-center h3">New Customer Registration</div>
       <form action="customer_registration_action.jsp" method="post" enctype="multipart/form-data">
         <div  class="mt-2">
           <input type="text" name="name" placeholder="Enter Name" class="form-control">
         </div>
         <div  class="mt-2">
           <input type="email" name="email" placeholder="Enter email"  class="form-control">
         </div>
         <div  class="mt-2">
           <input type="phone" name="phone" placeholder="Enter phone"  class="form-control" >
         </div>
         <div  class="mt-2">
           <input type="password" name="password" placeholder="Enter password"  class="form-control">
         </div>
         <div  class="mt-2">
           <textarea name=address placeholder="Enter your address"  class="form-control"></textarea>
         </div>
         <div class="mt-2">
           <input type="file" name="picture"  class="form-control">
         </div>
          <input type="submit" value="Register" class="btn btn-primary w-100 mt-3">
       </form>
      </div>
     </div>
  </div>
 </div>