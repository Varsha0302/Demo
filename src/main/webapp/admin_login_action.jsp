<% 
   String userName = request.getParameter("userName");
   String password = request.getParameter("password");
   
   if(userName.equalsIgnoreCase("admin")&&password.equalsIgnoreCase("admin")){
	   session.setAttribute("role", "admin");
	   response.sendRedirect("adminhome.jsp");
	   
   }else{
	  response.sendRedirect("message.jsp?message=invalid loginDetails &color=text-danger");
   }
   

%>