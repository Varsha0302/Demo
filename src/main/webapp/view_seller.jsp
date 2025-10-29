<%@  include file ="adminhead.jsp" %>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>


<%
   Connection connection = DemoJDBC.getConnection();
   Statement statement = connection.createStatement();
   
    ResultSet rs =statement.executeQuery("select * from sellers");
%>
 
  <div class="text-center h3 mt-3">View Sellers</div>
 <table class="table mt-3 table-bordered">
  <thead>
    <tr>
     <th>Seller Id</th>
     <th>Name</th>
     <th>Email</th>
     <th>Phone</th>
     <th>Address</th>
     
    </tr>
  </thead>
  <tbody>
   <% while(rs.next()){%>
     <tr>
      <td><%=rs.getString("seller_id") %></td>
      <td><%=rs.getString("name") %></td>
      <td><%=rs.getString("email") %></td>
      <td><%=rs.getString("phone") %></td>
      <td><%=rs.getString("address") %></td>
     </tr>
   <%} %>
  </tbody>
 </table>
