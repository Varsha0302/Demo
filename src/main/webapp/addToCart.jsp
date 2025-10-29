<%@page import="java.util.Date"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%@  include file ="customerhead.jsp" %>

<% 

   String product_id = request.getParameter("product_id");
   String seller_id = request.getParameter("seller_id");
   String Price = request.getParameter("price");
   String quantity = request.getParameter("quantity");
   String customer_id = (String)session.getAttribute("customer_id");
   String order_id="";
   
   Date date = new Date();

   Connection connection = DemoJDBC.getConnection();
   Statement statement   = connection.createStatement();
   
   ResultSet rs = statement.executeQuery("select * from orders where seller_id='"+seller_id+"'and customer_id='"+customer_id+"' and status='Cart'");
   
   if(rs.next()){
	   order_id = rs.getString("order_id");

   }else{
	   int a = statement.executeUpdate("insert into orders(date,status,seller_id,customer_id)values('"+date+"','Cart','"+seller_id+"','"+customer_id+"')",Statement.RETURN_GENERATED_KEYS);
	   ResultSet lastrow = statement.getGeneratedKeys();
		  if (lastrow.next()) {
			  order_id = lastrow.getString(1);
	     }
   }
   ResultSet rs2 = statement.executeQuery("select * from orderitems where order_id='"+order_id+"' and product_id='"+product_id+"'");
   if(rs2.next()){
	   int quantity2 = Integer.parseInt(quantity);
	   int itemQuantity = Integer.parseInt(rs2.getString("quantity"));
	   int addQuantity = itemQuantity+quantity2;
	   int a2 = statement.executeUpdate("update orderitems set quantity='"+addQuantity+"' where order_id='"+order_id+"' and product_id='"+product_id+"' ");
	   if(a2>0){
		   ResultSet order = statement.executeQuery("select * from orders where order_id='"+order_id+"'");
		   if(order.next()){
			   float totalPrice = order.getFloat("totalPrice");
			   float itemPrice = Float.parseFloat(quantity)*Float.parseFloat(Price);
			   float totalPrice2 = totalPrice+itemPrice;
			   int aa = statement.executeUpdate("update orders set totalPrice='"+totalPrice2+"' where order_id='"+order_id+"'");
		   }
		   response.sendRedirect("cmessage.jsp?message=Item Updated Cart");
	   }
	   
   }else{
	   int a3 = statement.executeUpdate("insert into orderitems (quantity,order_id,product_id) values ('"+quantity+"','"+order_id+"','"+product_id+"')");
	   if(a3>0){
		   ResultSet order = statement.executeQuery("select * from orders where order_id='"+order_id+"'");
		   if(order.next()){
			   float totalPrice = order.getFloat("totalPrice");
			   float itemPrice = Float.parseFloat(quantity)*Float.parseFloat(Price);
			   float totalPrice2 = totalPrice+itemPrice;
			   int aa = statement.executeUpdate("update orders set totalPrice='"+totalPrice2+"' where order_id='"+order_id+"'");
		   }
		   response.sendRedirect("cmessage.jsp?message=Item Added Cart");
	   }
   }
   

   
   
   
   
   
	  
	 
	  
%>