<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.oreilly.servlet.MultipartRequest"%>
<% 

	String path=application.getRealPath("pictures");
	MultipartRequest multi=new MultipartRequest(request,path);
	String name=multi.getParameter("name");
	String email = multi.getParameter("email");
	String phone = multi.getParameter("phone");
	String password = multi.getParameter("password");
	String address = multi.getParameter("address");
	String picture = multi.getFilesystemName("picture");
	
	
	Connection connection = DemoJDBC.getConnection();
	Statement statement = connection.createStatement();
	
	ResultSet rs = statement.executeQuery("select * from customers where email='"+email+"' or phone='"+phone+"'");
	
	if(rs.next()){
		response.sendRedirect("message.jsp?message=Duplicate Details&color=text-danger");
	}else{
		int a = statement.executeUpdate("insert into customers (name,email,phone,password,address,picture) values('"+name+"','"+email+"','"+phone+"','"+password+"','"+address+"','"+picture+"')");
		response.sendRedirect("message.jsp?message=Registered Successfully&color=text-success");
	}
  
%>