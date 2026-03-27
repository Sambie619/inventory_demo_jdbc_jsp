<%@ include file="AdHeader.jsp" %>
<%@page import="java.util.ArrayList"%>
<%@page import="com.telious.beans.Sales"%>
<%@page import="com.telious.dao.SalesDAO"%>





<div class="login_outer" >
<div class="cnt">
<h1>SALES</h1>

  <table width="711" border="1" align="center">
<tr>
	<td width="59"><span style="font-size: 14">Sl.No</span></td>
	<td width="81"><span style="font-size: 14">Order No</span></td>
	<td width="81"><span style="font-size: 14">Order Date</span></td>
	<td width="81"><span style="font-size: 14">Customer ID</span></td>	
	<td width="81"><span style="font-size: 14">Customer Name</span></td>
    <td width="81"><span style="font-size: 14">Item ID</span></td>
    <td width="81"><span style="font-size: 14">Item Name</span></td>      
    <td width="81"><span style="font-size: 14">Quantity</span></td>
    <td width="81"><span style="font-size: 14">Item Price</span></td>  
    <td width="81"><span style="font-size: 14">Total Price</span></td>      
	
	
	
</tr>

  
	<%
			int i=1;
			Sales order=new Sales();
	  		
			ArrayList<Sales> sale=SalesDAO.getAllOrderDetails(order);
			for(Sales o : sale){
                    
						
	  
	  %>

   <tr>
	<td width="61" height="20"><span style="font-size: 14"><%=i%></span></td>
	<td width="83"><div align="center"><span style="font-size: 14"><%=o.getSalesId()%></span></div></td>
	<td width="83"><div align="center"><span style="font-size: 14"><%=o.getSalesDate()%></span></div></td>
	<td width="83"><div align="center"><span style="font-size: 14"><%=o.getCustId()%></span></div></td>
	<td width="83"><div align="center"><span style="font-size: 14"><%=o.getCustName()%></span></div></td>
	<td width="83"><div align="center"><span style="font-size: 14"><%=o.getItemId()%></span></div></td>
	<td width="83"><div align="center"><span style="font-size: 14"><%=o.getItemName()%></span></div></td>	
	<td width="83"><div align="center"><span style="font-size: 14"><%=o.getQuantity()%></span></div></td>	
	<td width="83"><div align="center"><span style="font-size: 14"><%=o.getItemPrice()%></span></div></td>
    <td width="83"><div align="center"><span style="font-size: 14"><%=o.getTotal()%></span></div></td>  
	</tr>
	
	
<%
i++;
}
%>

</table>




</div>
</div>
<div class="clear"></div>

</body>
</html>