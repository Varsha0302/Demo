<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%@ include file ="customerhead.jsp" %>
<%
  String customer_id = (String)session.getAttribute("customer_id");
  Connection connection =DemoJDBC.getConnection();
  Statement statement=connection.createStatement();
  ResultSet wishlist=statement.executeQuery("select * from wishlist  where customer_id='"+customer_id+"'");
%>

<div class="container-fluid mt-3">
  <div class="row">
  
  <% while(wishlist.next()){ %>
   <%
   Statement statement2=connection.createStatement();
   ResultSet rs=statement2.executeQuery("select * from products  where product_id='"+wishlist.getString("product_id")+"'");

  
  %>
   <% while(rs.next()){ %>
	  <div class="col-md-3">
	  <div class="card mt-2" style="box-shadow: 0px 0px 6px 1px #FF8C00;">
	       <img class="image" src="products/<%=rs.getString("picture")%>" style="height:300px">
	       <div class="text-center h3 product_name"><%=rs.getString("name")%></div>
			       <div class="row p-2">
	       <div class="col-md-6">Quantity : <%=rs.getString("quantity")%></div>
	       <div class="col-md-6">Price : $<%=rs.getString("price")%></div>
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
	       <a href="removeWishList.jsp?wishlist_id=<%=wishlist.getString("wishlist_id") %>" class="btn btn-danger mt-3">Remove</a>
	       
	  </div>
	  </div>
  <%}%>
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