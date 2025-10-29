<%@  include file ="adminhead.jsp" %>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="database.DemoJDBC"%>
<%@page import="java.sql.Connection"%>
<%
 Connection connection=DemoJDBC.getConnection();
 Statement statement=connection.createStatement();
 ResultSet rs=statement.executeQuery("select* from brands");
%>

<div class="container-fluid mt-2">
  <div class="row">
   <div class="col-md-4">
     <div class="card p-4 mt-3">
       <form action="add_brand_action.jsp" method="post">
          <div>
            <input type="text" name="name" class="form-control" placeholder="Enter Brand Name">
          </div>
           <input type="submit" value="Add" class=" btn btn-primary mt-3 w-100"> 
       </form>
     </div>
   </div>
    <div class="col-md-8"> 
    <table class="table mt-3 table-bordered">
  <thead>
    <tr>
     <th>Brand Id</th>
     <th>Brand Name</th>
    </tr>
  </thead>
  <tbody>
   <% while(rs.next()){%>
     <tr>
      <td><%=rs.getString("brand_id") %></td>
      <td><%=rs.getString("name") %></td>
     </tr>
   <%} %>
  </tbody>
 </table>   
    </div>
  </div>
</div>