<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.util.Date"%>
<%
  String product_id=request.getParameter("product_id");
  String rating=request.getParameter("rating");
  String review=request.getParameter("review");
  String customer_id = (String)session.getAttribute("customer_id");
  Date date=new Date();
  
  Connection connection = DemoJDBC.getConnection();
  Statement statement=connection.createStatement();
  int a=statement.executeUpdate("insert into reviews(rating,review,customer_id,date,product_id)values('"+rating+"','"+review+"','"+customer_id+"','"+date+"','"+product_id+"')");
  if(a>0){
	  response.sendRedirect("cmessage.jsp?message=your response has been submitted&colo=text-success");
  } else{
	  response.sendRedirect("cmessage.jsp?message=failed to submitted&colo=text-danger");
	  
  }
%>