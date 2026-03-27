<%@ include file="AdHeader.jsp" %>
<%@page language="java" import="java.sql.*,java.util.*" %>
 <%-- Step 1: import package  business() class--%>
<%@page import="com.telious.dao.SalesDAO"%>  <%-- Step 1: import package getter/setter class--%>
<%@page import="com.telious.beans.Sales"%>  <%-- Step 1: import package getter/setter class--%>




<%
	String v=request.getParameter("v");
	System.out.println(v);
	
	String caption="";
	
	if(v.equals("0")){
		caption="";
	}
	else if(v.equals("1")){
		caption="Exist!!!";
	}
	else if(v.equals("2")){
		caption="Inserted...";
	}
	else if(v.equals("3")){
		caption="OOPS !!! Failure. Please insert again...";
	}
	else if(v.equals("4")){
		caption="Updated...";
	}
	else if(v.equals("5")){
		caption="Deleted...";
	}

%>



<script>

function hideCaption()
{
	document.form.capt.value="";
}
</script>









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
	<td width="17"><span style="font-size: 14"></span></td>
	
	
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
	<td width="83"><div class="pr_edit"><a href="AdSalesDeleteAction.jsp?id=<%=o.getSalesId()%>&t=e&v=0">Delete</a></div></td>
	</tr>
	
	
<%
i++;
}
%>

</table>

<table>
 <tr>
    <td>&nbsp;</td>
    <td>
      		   <input type="text" name="capt" value="<%=caption%>" size="40"  class="aler_text" readOnly />

    </td>
  </tr>
</table>



</div>
</div>
<div class="clear"></div>

</body>
</html>
