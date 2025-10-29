<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%
  String orderItem_id = request.getParameter("orderItem_id");

  Connection connection=DemoJDBC.getConnection();
  Statement statement=connection.createStatement();
  int a= statement.executeUpdate("delete from orderitems where orderItem_id='"+orderItem_id+"'") ;
  if(a>0){
	  response.sendRedirect("cmessage.jsp?message=Item Removed&color=text-danger");
  }
  
%>