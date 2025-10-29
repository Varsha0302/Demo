<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%@  include file ="seller_head.jsp" %>
<%
   Connection connection = DemoJDBC.getConnection();
   Statement statement = connection.createStatement();
   String seller_id =(String)session.getAttribute("seller_id");
   String category_id = request.getParameter("category_id");
   String brand_id = request.getParameter("brand_id");
   String search = request.getParameter("search");
   if(category_id==null){
	   category_id="";
   }
   if(brand_id==null){
	   brand_id="";
   }
   if(search==null){
	   search="";
   }
   String sql = "";
   
   if(category_id.equalsIgnoreCase("") && brand_id.equalsIgnoreCase("") && search.equalsIgnoreCase("")){
	   sql = "select * from products where seller_id='"+seller_id+"'";
   }else if(!category_id.equalsIgnoreCase("") && brand_id.equalsIgnoreCase("") && search.equalsIgnoreCase("")){
	   sql = "select * from products where seller_id='"+seller_id+"' and  category_id='"+category_id+"'";
   }
   else if(category_id.equalsIgnoreCase("") && !brand_id.equalsIgnoreCase("") && search.equalsIgnoreCase("")){
	   sql = "select * from products where seller_id='"+seller_id+"' and  brand_id='"+brand_id+"'";
   }
   else if(category_id.equalsIgnoreCase("") && brand_id.equalsIgnoreCase("") && !search.equalsIgnoreCase("")){
	   sql = "SELECT * FROM products WHERE seller_id = '" + seller_id + "' AND name LIKE '%" + search + "%'";

   }
   
   
   
   ResultSet rs = statement.executeQuery(sql);
   
   Statement  statement2 = connection.createStatement();
   ResultSet category = statement2.executeQuery("select * from category");
   Statement  statement3 = connection.createStatement();
   ResultSet brands = statement3.executeQuery("select * from brands");

%>
<form action="view_products.jsp">
 <div class="container-fluid mt-3">
 <div class="row">
  <div class="col-md-3 mt-2">
  <select class="form-control p-2" name="category_id" onchange="this.form.submit()">
            <option value="">Choose Category</option>
            <% while(category.next()){ %> 
              <option value="<%=category.getString("category_id") %>"><%=category.getString("name") %></option>
            <%} %>
         </select>
   </div>
  <div class="col-md-3 mt-2">
  <select class="form-control p-2" name="brand_id" onchange="this.form.submit()">
            <option value="">Choose Brand</option>
            <% while(brands.next()){ %> 
              <option value="<%=brands.getString("brand_id") %>"><%=brands.getString("name") %></option>
            <%} %>
         </select>
  </div>
  <div class="col-md-3 mt-2">
    <input type="search" name="search" placeholder="Search Product " class="form-control p-2" onchange="this.form.submit()">
  </div>
  
 </div>
 </div>
 </form>
<div class="container-fluid mt-3">
  <div class="row">
  <% while(rs.next()){ %>
	  <div class="col-md-3">
	  <div class="card mt-2" style="box-shadow: 0px 0px 0px 1px #FF8C00;">
	       <img class="image" src="products/<%=rs.getString("picture")%>" style="height:300px">
	       <div class="text-center h3 product_name"><%=rs.getString("name")%></div>
	       <div class="row">
	       <div class="col-md-6">Quantity : <%=rs.getString("quantity")%></div>
	       <div class="col-md-6">Price : $<%=rs.getString("price")%></div>
	       </div>
	  </div>
	  </div>
  <%}%>
  </div>
</div>



<style>
   .product_name {
      position: absolute;
      top: 80%;
      left: 50%;
      transform: translate(-50%, -50%);
      color: white;
      background-color: rgba(0, 0, 0, 0.5); /* optional for better readability */
      padding: 10px;
      border-radius: 5px;
      font-size: 20px;
      text-align: center;
    }
</style>
 