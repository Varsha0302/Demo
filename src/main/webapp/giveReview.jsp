<%@  include file ="customerhead.jsp" %>
<%
  String product_id = request.getParameter("product_id");
%>

<div class="container-fluid mt-3">
  <div class="row">
   <div class="col-md-4"></div>
     <div class="col-md-4">
       <div class="card p-3">
       <div class="text-center h3">Give Review</div>
        <form action ="giveReviewAction.jsp" method="post">
        <input type="hidden"name="product_id" value="<%=product_id%>">
          <select name="rating" class="form-control">
            <option>5</option>
            <option>4</option>
            <option>3</option>
            <option>2</option>
            <option>1</option>
          </select>
          <textarea name="review"  placeholder="Enter Review" class="form-control mt-2"></textarea>
          <input type="submit" value="Give Review" class="btn btn-primary w-100 mt-3">
        </form>
       </div>
     </div>
   <div class="col-md-4"></div>
  </div>
</div>