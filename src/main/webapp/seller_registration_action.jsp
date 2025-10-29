
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<% String name = request.getParameter("name");
String email = request.getParameter("email");
String phone = request.getParameter("phone");
String password = request.getParameter("password");
String address = request.getParameter("address");


 Connection connection = DemoJDBC.getConnection();
 Statement statement = connection.createStatement();
 
 ResultSet rs = statement.executeQuery("select * from sellers where email='"+email+"' or phone='"+phone+"'");
	
	if(rs.next()){
		response.sendRedirect("message.jsp?message=Duplicate Details&color=text-danger");
	}else{
		int a = statement.executeUpdate("insert into sellers (name,email,phone,password,address) values('"+name+"','"+email+"','"+phone+"','"+password+"','"+address+"')");
		response.sendRedirect("message.jsp?message=Registered Successfully&color=text-success");
	}
 
 
 
 %>