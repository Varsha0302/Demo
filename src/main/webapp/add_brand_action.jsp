
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%
  String name = request.getParameter("name");
  Connection connection = DemoJDBC.getConnection();
  Statement statement = connection.createStatement();
  ResultSet rs = statement.executeQuery("select * from brands where name='"+name+"'");
  
  if(rs.next()){
	  response.sendRedirect("admin_message.jsp?= Duplicate brand&color=text-danger");
  }else{
	  int a=statement.executeUpdate("insert into brands(name)values('"+name+"')");
	   response.sendRedirect("admin_message.jsp?message=Brand Added Successfully");
     varsha
  }
%>