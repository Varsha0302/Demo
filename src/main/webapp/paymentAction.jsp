 <%@page import="java.util.Date"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<% 
   String payment_type = request.getParameter("payment_type");
   String cardname  = request.getParameter("cardname");
   String cardnumber  = request.getParameter("cardnumber");
   String cvv = request.getParameter("cvv");
   String expirecard = request.getParameter("expirecard");
   
   String totalPrice =request.getParameter("totalPrice");
   String order_id =request.getParameter("order_id");
   
   Connection connection = DemoJDBC.getConnection();
   Statement statement   = connection.createStatement();
   
   int a=statement.executeUpdate("update orders set status='Ordered' where order_id='"+order_id+"'");
   if(a>0){
	   String customer_id =(String)session.getAttribute("customer_id");
	   int a2=statement.executeUpdate("insert into payments(amount, status, transactionDate, cvv, expDate, cardNumber, customer_id)values('"+totalPrice+"','Payment Successful','"+new Date()+"','"+cvv+"','"+expirecard+"','"+cardnumber+"','"+customer_id+"')");
	   if(a2>0){
		   response.sendRedirect("cmessage.jsp?message=Order Placed&color=text-success");
	   }
   }else{
	   response.sendRedirect("cmessage.jsp?message=Failed To Place Order&color=text-danger"); 
   }
 %>