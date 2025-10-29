<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%@  include file ="customerhead.jsp" %>
<%
   Connection connection = DemoJDBC.getConnection();
   Statement statement = connection.createStatement();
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
	   sql = "select * from products ";
   }else if(!category_id.equalsIgnoreCase("") && brand_id.equalsIgnoreCase("") && search.equalsIgnoreCase("")){
	   sql = "select * from products where category_id='"+category_id+"'";
   }
   else if(category_id.equalsIgnoreCase("") && !brand_id.equalsIgnoreCase("") && search.equalsIgnoreCase("")){
	   sql = "select * from products where brand_id='"+brand_id+"'";
   }
   else if(category_id.equalsIgnoreCase("") && brand_id.equalsIgnoreCase("") && !search.equalsIgnoreCase("")){
	   sql = "SELECT * FROM products WHERE  name LIKE '%" + search + "%'";

   }
   
   
   
   ResultSet rs = statement.executeQuery(sql);
   
   Statement  statement2 = connection.createStatement();
   ResultSet category = statement2.executeQuery("select * from category");
   Statement  statement3 = connection.createStatement();
   ResultSet brands = statement3.executeQuery("select * from brands");

%>
<form action="products.jsp">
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
 </form >
<div class="container-fluid mt-3">
  <div class="row">
  <% while(rs.next()){ %>
	  <div class="col-md-3">
	   <div class="card mt-2" style="box-shadow: 0px 0px 6px 1px #FF8C00;">
	    <img class="image" src="products/<%=rs.getString("picture")%>" style="height:300px">
	      <div class="text-center h3 product_name"><%=rs.getString("name")%></div>
		    <div class="product_fav">
		        <a href="addToWishlist.jsp?product_id=<%=rs.getString("product_id")%>">
		          <img src="https://cdn-icons-png.flaticon.com/512/833/833472.png" style="width:16px; height:16px;">
		        </a>
		     </div>	
	           <div class="row p-2">
	            <div class="col-md-6">Quantity : <%=rs.getString("quantity")%></div>
	             <div class="col-md-6">Price : $<%=rs.getString("price")%></div>
	              <%
	       
	               Statement statement4 = connection.createStatement();
	               ResultSet rating = statement4.executeQuery("select avg(rating) as rating from reviews where product_id='"+rs.getString("product_id")+"'");
	              %>
	               <%while(rating.next()) {%>
	                 <div class="h6"><%=rating.getString("rating") %></div>
	               <%} %>
	           </div>
	           <form action="addToCart.jsp" method="post">
		              <input type="hidden" name="product_id" value="<%=rs.getString("product_id")%>">
		              <input type="hidden" name="seller_id" value="<%=rs.getString("seller_id")%>">
		              <input type="hidden" name="price" value="<%=rs.getString("price")%>">
		       
	                   <div class="row p-2">
	                     <div class="col-md-7">
	                       <div>
	                        <input type ="number" name="quantity" class="mt-3 p-2 form-control" max=<%=rs.getString("quantity") %> placeholder="Enter Quantity" required>
	                       </div>
	                      </div>
	                         <div class="col-md-5">
	                           <input type ="submit" value="Add To Cart" class="mt-3 btn btn-danger" style="margin-rigth:7px">
	                          </div>	           
	                    </div>
	             </form>
	       
	      </div>
	   </div>
    <%}%>
  </div>
</div>



<style>
   .product_name {
      position: absolute;
      top: 60%;
      left: 50%;
      transform: translate(-50%, -50%);
      color: white;
      background-color: rgba(0, 0, 0, 0.5); /* optional for better readability */
      padding: 10px;
      border-radius: 5px;
      font-size: 20px;
      text-align: center;
    }
.product_fav {
  position: absolute;
  top: 10px;
  right: 10px;
  width: 25px;
  height: 25px;
  background-color: rgba(0, 0, 0, 0.6);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
}

.product_fav img {
  width: 14px;
  height: 14px;
}
</style>

 