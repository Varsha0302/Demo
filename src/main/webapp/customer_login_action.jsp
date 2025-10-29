<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<% 
String email = request.getParameter("email");
String password = request.getParameter("password");


Connection connection = DemoJDBC.getConnection();
Statement statement = connection.createStatement();


ResultSet rs=statement.executeQuery("select * from customers where email='"+email+"' and password='"+password+"'");
 if(rs.next()){
	 session.setAttribute("customer_id",rs.getString("customer_id"));
	 session.setAttribute("role", "customer");
	 response.sendRedirect("customerhome.jsp");
 }else{
	 response.sendRedirect("message.jsp?=Invalid Login Details");
 }


%>