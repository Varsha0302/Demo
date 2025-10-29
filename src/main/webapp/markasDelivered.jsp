<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<% 

   String order_id = request.getParameter("order_id");
  
   Connection connection = DemoJDBC.getConnection();
   Statement statement=connection.createStatement();
   
   int a=statement.executeUpdate("update orders set status='Delivered' where order_id='"+order_id+"'");
   if(a>0){
	   response.sendRedirect("cmessage.jsp?message=Order Delivered&color=text-success");
   }else{
	
	   response.sendRedirect("cmessage.jsp?message=Failed to Update&color=text-danger");
   }
   
%>