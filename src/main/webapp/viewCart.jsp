<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%@  include file ="customerhead.jsp" %>
<%

Connection connection = DemoJDBC.getConnection();
Statement  statement = connection.createStatement();
String customer_id =(String)session.getAttribute("customer_id");

ResultSet rs = statement.executeQuery("select * from orders where customer_id='"+customer_id+"' and status='Cart'");

%>

<div class="container-fluid mt-3">
<div class="h3 text-center">Cart </div>
   <div class="row">
   <% while(rs.next()){%>
     <div class="card p-3 mt-4">
     
       <div class="row">
         <div class="col-md-3">
	         <div>Date :</div>
	         <div><%=rs.getString("date")%></div>
         </div>
         <div class="col-md-3">
	         <div>Customer :</div>
	         <% 
	           Statement st2=connection.createStatement();
	           ResultSet customer = st2.executeQuery("select * from customers where customer_id='"+rs.getString("customer_id")+"'");
	         %>
	         <%while(customer.next()){ %>
	  
	         <div><%=customer.getString("name")%></div>
	         <%}%>
         </div>
         <div class="col-md-3">
	         <div>Seller :</div>
	         <% 
	          Statement st3=connection.createStatement();
	           ResultSet seller = st2.executeQuery("select * from sellers where seller_id='"+rs.getString("seller_id")+"'");
	         %>
	         <%while(seller.next()){ %>
	  
	         <div><%=seller.getString("name")%></div>
	         <%}%>
	         
         </div>
         <div class="col-md-3">
	         <div>Status :</div>
	         <div><%=rs.getString("status")%></div>
         </div>
          <table class="table mt-3 table-bordered" border="1">
			  <thead>
			    <tr>
			     <th>ProductName</th>
			     <th>Ordered Quantity</th>
			     <th>Price</th>
			      <th>Total Price (O*P)</th>
			      <th>Remove</th>
			    
			     
			    </tr>
			  </thead>
			  <tbody>
			   <%
			    Statement st4 = connection.createStatement();
			    ResultSet orderitems = st4.executeQuery("select * from orderitems where order_id='"+rs.getString("order_id")+"'");
			    		
			    %>
			    <% while(orderitems.next()){%>
			    <%
			      Statement st5= connection.createStatement();
			      ResultSet product = st5.executeQuery("select * from products where product_id='"+orderitems.getString("product_id")+"'");
			    %>
			    <%while(product.next()){ %>
			      <tr>
			       <td><img class="image" src="products/<%=product.getString("picture")%>" style="height:50px"><br><%=product.getString("name") %></td>
			       <td><%=orderitems.getString("quantity") %></td>
			        <td>$<%=product.getString("price") %></td>
			        <td>$<%=Float.parseFloat(orderitems.getString("quantity"))*Float.parseFloat(product.getString("price")) %></td>
			        <td><a class="btn btn-danger" href="removeCart.jsp?orderItem_id=<%=orderitems.getString("orderItem_id") %>">Remove</a></td>
			      </tr>
			    <% }%>
			     <% }%> 
			     <tr>
			     <td></td>
			     <td></td>
			     <td></td>
			      <td>$ <b><%=rs.getString("totalPrice") %></b></td>
			     </tr>
			      </tbody>
            </table>
             <div class="row">
                 <div class="col-md-4"></div>
                 <div class="col-md-4"></div>
                 <div class="col-md-4">
                   <form action="orderNowAction.jsp" method="post">
                   <input type="hidden" name="totalPrice" value="<%=rs.getString("totalPrice") %>">
                   <input type="hidden" name="order_id" value="<%=rs.getString("order_id") %>">
                   <input type="submit" class="btn btn-primary mt-3 w-50" value="Order Now">
                   </form>
                 </div>
                  
             </div>
 
         
         
       </div>
     </div>
     <%} %>
   </div>
</div>