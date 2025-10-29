<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>


<%
String role =(String)session.getAttribute("role");

if(role.equalsIgnoreCase("seller")){%>
	<%@  include file ="seller_head.jsp" %>
<%}else if(role.equalsIgnoreCase("customer")){%>
	<%@  include file ="customerhead.jsp" %>
<%}	

Connection connection = DemoJDBC.getConnection();
Statement  statement = connection.createStatement();

String sql ="";
if(role.equalsIgnoreCase("customer")){ 
	String customer_id =(String)session.getAttribute("customer_id");
	sql = "select * from orders where customer_id='"+customer_id+"' and (status='Delivered')";
	
}else if(role.equalsIgnoreCase("seller")){
	String seller_id =(String)session.getAttribute("seller_id");
	sql = "select * from orders where seller_id='"+seller_id+"' and (status='Delivered')";
}
ResultSet rs = statement.executeQuery(sql);	

%>

<div class="container-fluid mt-3">
<div class="h3 text-center">My Orders History</div>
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
			    <%while(product.next()){ 
			    %>
			   
			      <tr>
			       <td><img class="image" src="products/<%=product.getString("picture")%>" style="height:50px"><br><%=product.getString("name") %>
			        <br>
			        <% 
			        	 Statement st6 = connection.createStatement();
					     ResultSet rating = st6.executeQuery("select * from reviews where product_id='"+product.getString("product_id")+"' and customer_id='"+rs.getString("customer_id")+"'"); 

			        %>
			        <%if(!rating.next()) {%>
			        <a href="giveReview.jsp?product_id=<%=product.getString("product_id")%>" class="btn btn-primary mt-3">Give Review</a>
			        <%} %>
			       </td>
			       <td><%=orderitems.getString("quantity") %></td>
			        <td>$<%=product.getString("price") %></td>
			        <td>$<%=Float.parseFloat(orderitems.getString("quantity"))*Float.parseFloat(product.getString("price")) %></td>
			        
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
                
                 </div>
                  
             </div>
 
         
         
       </div>
     </div>
     <%} %>
   </div>
</div>