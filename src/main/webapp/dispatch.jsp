<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<% 

   String order_id = request.getParameter("order_id");
  
   Connection connection = DemoJDBC.getConnection();
   Statement statement=connection.createStatement();
   
   int a=statement.executeUpdate("update orders set status='Dispatched' where order_id='"+order_id+"'");
   if(a>0){
	   response.sendRedirect("smessage.jsp?message=Dispatched&color=text-success");
   }else{
	
	   response.sendRedirect("smessage.jsp?message=Failed to Update&color=text-danger");
   }
   
%>