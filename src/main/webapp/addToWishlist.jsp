<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%
  String product_id = request.getParameter("product_id");
  String customer_id = (String)session.getAttribute("customer_id");

   Connection connection = DemoJDBC.getConnection();
   Statement  statement=connection.createStatement();
   ResultSet rs = statement.executeQuery("select * from  wishlist where product_id='"+product_id+"' and customer_id='"+customer_id+"'");
   if(rs.next()){
	   response.sendRedirect("cmessage.jsp?message=Product Already Added in Wishlist&color=text-primary");
   }else{
	   int a=statement.executeUpdate("insert into wishlist(product_id,customer_id)values('"+product_id+"','"+customer_id+"')");
	   if(a>0){
		   response.sendRedirect("cmessage.jsp?message=Product Added To Wishlist&color=text-success");
	   }else{
		   response.sendRedirect("cmessage.jsp?message=Failed TO Added&color=text-danger"); 
	   }
   }
  
%>