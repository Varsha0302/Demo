<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%
   String wishlist_id=request.getParameter("wishlist_id");
   Connection connection=DemoJDBC.getConnection();
   Statement statement=connection.createStatement();
   int a=statement.executeUpdate("delete from wishList where wishlist_id='"+wishlist_id+"'");
   if(a>0){
	   response.sendRedirect("cmessage.jsp?message=Product Removed From Wishlist&color=text-primary");
   }else{
	   response.sendRedirect("cmessage.jsp?message=Product NOt Removed From Wishlist&color=text-danger");  
   }
   %>