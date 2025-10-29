<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<% 
String email = request.getParameter("email");
String password = request.getParameter("password");


Connection connection = DemoJDBC.getConnection();
Statement statement = connection.createStatement();


ResultSet rs=statement.executeQuery("select * from sellers where email='"+email+"' and password='"+password+"'");
 if(rs.next()){
	 session.setAttribute("seller_id",rs.getString("seller_id"));
	 session.setAttribute("role","seller");
	 response.sendRedirect("seller_home.jsp");
 }else{
	 response.sendRedirect("message.jsp?message=Invalid Login Details");
 }


%>