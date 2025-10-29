<%@  include file ="seller_head.jsp" %>

<%
  String message = request.getParameter("message");
  String color = request.getParameter("color");

%>
<div class="text-center mt-5">
<div class="<%=color %> h3 "><%=message %></div>
</div>