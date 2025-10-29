<%@  include file ="customerhead.jsp" %>
<%
  String totalPrice =request.getParameter("totalPrice");
  String order_id =request.getParameter("order_id");
   
   
%>
<div class="container_fluid">
<div class="row mt-5">
			<div class="col-md-4"></div>
			<div class="col-md-4">
			<div class="card p-3">
			   
				<form action="paymentAction.jsp" method='post'>
				<input type="hidden" name="order_id" value="<%=order_id %>">
				<input type="hidden" name="totalPrice" value="<%=totalPrice %>">
					<div class="mt-2">
					<div class="text-center h4">Payable : $ <%=totalPrice %></div>
						<label>Card Type</label>	
						<select name="payment_type" class="form-control">
							<option>Credit Card</option> 
							<option>Debit Card</option>
						</select>
					</div>
					<div class="mt-2">
						<label>Name of the Card</label>
						<input type="text" name="cardname" class="form-control" placeholder="Enter Card Name">
					</div>
					<div class="mt-2">
						<label>Card Number</label>
						<input type="number" name="cardnumber" class="form-control" placeholder="Enter Card Number">
					</div>
					<div class="mt-2">
						<label>CVV</label>
						<input type="number" name="cvv" class="form-control" placeholder="Enter CVV">
					</div>
					<div class="mt-2">
						<label>Expire Card</label>
						<input type="text" name="expirecard" class="form-control" placeholder="Enter Expirecard">
					</div>
					<div class="mt-2">
						<div>
							<input type="submit"  value="Pay" class="btn btn-primary w-100">
						</div>
					</div>
				</form>
		</div>
			</div>
			<div class="col-md-4"></div>
		</div>
		</div>	