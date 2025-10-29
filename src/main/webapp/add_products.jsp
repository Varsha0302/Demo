<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%@  include file ="seller_head.jsp" %>
<%
   Connection connection = DemoJDBC.getConnection();
   Statement  statement = connection.createStatement();
   ResultSet category = statement.executeQuery("select * from category");
   Statement  statement2 = connection.createStatement();
   ResultSet brands = statement2.executeQuery("select * from brands");
%>
<div class="container-fluid  mt-4">
<div class="row">  
  <div class="col-md-4"></div>
  <div class="col-md-4">
    <div class="card p-4">
    <div class="text-center h3">Add New Product</div>
      <form action="addProductAction.jsp" method="post" enctype="multipart/form-data">
       <div class="mt-2">
         <label>Name</label>
        <input type="text" name="name" class="form-control" placeholder="Enter Product Name">        
       </div>
       <div class="mt-2">
       <label>Quantity</label>
        <input type="number" name="quantity" class="form-control" placeholder="Enter Quantity">        
       </div>
       <div class="mt-2">
       <label>Price</label>
        <input type="number" name="price" class="form-control" placeholder="Enter Price">       
       </div>
       <div class="mt-2">
       <label>Upload Picture</label>
        <input type="file" name="picture" class="form-control">       
       </div>
       <div class="mt-2">
       <label>Description</label>
        <textarea  name="description"  placeholder="Enter Description" class="form-control"></textarea>       
       </div>
       <div class="mt-2">
       <label>Categories</label>
         <select class="form-control" name="category_id">
            <option>Choose Category</option>
            <% while(category.next()){ %> 
              <option value="<%=category.getString("category_id") %>"><%=category.getString("name") %></option>
            <%} %>
         </select>
       </div>
       <div class="mt-2">
       <label>Brands</label>
         <select class="form-control" name="brand_id">
            <option>Choose Brand</option>
            <% while(brands.next()){ %> 
              <option value="<%=brands.getString("brand_id") %>"><%=brands.getString("name") %></option>
            <%} %>
         </select>
       </div>
       <input type="submit" value="Add Product" class="btn btn-primary mt-3 w-100">
      </form>
    </div>
  </div>>
<div class="col-md-4"></div>
</div>
</div>  