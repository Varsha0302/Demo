<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%@page import="com.oreilly.servlet.MultipartRequest"%>
<% 

	String path=application.getRealPath("products");
	MultipartRequest multi=new MultipartRequest(request,path);
	String name=multi.getParameter("name");
	String quantity = multi.getParameter("quantity");
	String price = multi.getParameter("price");
	String description = multi.getParameter("description");
	String category_id = multi.getParameter("category_id");
	String brand_id = multi.getParameter("brand_id");
	String seller_id =(String)session.getAttribute("seller_id");
	String picture = multi.getFilesystemName("picture");
	
	
	Connection connection = DemoJDBC.getConnection();
	Statement statement = connection.createStatement();
	
	ResultSet rs = statement.executeQuery("select * from products where name='"+name+"'");
	
	if(rs.next()){
		response.sendRedirect("smessage.jsp?message=Duplicate Product&color=text-danger");
	}else{
		int a = statement.executeUpdate("insert into products (name,quantity,price,description,category_id,brand_id,seller_id,picture) values('"+name+"','"+quantity+"','"+price+"','"+description+"','"+category_id+"','"+brand_id+"','"+seller_id+"','"+picture+"')");
		response.sendRedirect("smessage.jsp?message=Product Added Successfully&color=text-success");
	}
  
%>