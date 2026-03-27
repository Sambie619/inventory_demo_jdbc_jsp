
<%@ include file="AdHeader.jsp" %>

<%@page import="com.telious.beans.Item"%>
<%@page import="com.telious.dao.ItemDAO"%>
<%@page import="com.telious.beans.Customer"%>
<%@page import="com.telious.dao.CustomerDAO"%>
<%@page import="java.util.*"%>

<%
	String v=request.getParameter("v");
	System.out.println(v);
	
	String caption="";
	
	if(v.equals("0")){
		caption="";
	}
	else if(v.equals("1")){
		caption="Already Exist!!! Please check..";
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

function valForm()
{
	 var cname=document.form.cname.value;
	 if(cname=="---SELECT ONE--")
     {
             alert("Select a Customer");
				document.form.cname.focus();
				return false;
	 }
	 itemname
	 var itemname=document.form.itemname.value;
	 if(itemname=="---SELECT ONE--")
     {
             alert("Select an Item");
				document.form.itemname.focus();
				return false;
	 }
		
		if(document.form.qty.value=="")
        {
                alert("Enter Quantity");
				document.form.qty.focus();
				return false;
		}		
				
			
	document.form.submit();
}
function hideCaption()
{
	document.form.capt.value="";
}
</script>


<div class="login_outer" onclick="hideCaption();">
<div class="cnt">
<h1>Sales/Order Entry</h1>

<form id="form" name="form" method="post" action="AdSalesAddAction.jsp">

<table width="666" border="0" cellspacing="6" cellpadding="6">
  
 <tr>
    <td>Date</td>
    <td>
      <label for="textfield"></label>     
      <script>DateInput('odate', true, 'YYYY-MM-DD')</script>
    </td>
  </tr>
 
 
<tr>
   <td>Customer </td>   
      <label for="textfield"></label>
     
      <td><select name="cname" id="cname" tabindex="2" >
       <option>--SELECT ONE--</option>
             <%
             
           ArrayList<Customer> customer = CustomerDAO.listCustomer();
         
                        
   			for(Customer cust : customer){
				
				String custIdName=cust.getCustId()+"-"+cust.getCustName();
                              
                               
             %>   
             
          
             <option><%=custIdName%></option>
             <%}%>
             </select>
            </td>
  </tr>
  
  
  
  
   <tr>
   <td>Item </td>
   
      <label for="textfield"></label>
    
      <td><select name="itemname" id="itemname" tabindex="3" >
       <option>--SELECT ONE--</option>
             <%
             
           ArrayList<Item> item = ItemDAO.listItems();
         
                        
   			for(Item items : item){
				
				String itemIdName=items.getItemId()+"-"+items.getItemName();
                              
                               
             %>   
             
          
             <option><%=itemIdName%></option>
             <%}%>
             </select>
            </td>
  </tr>
  
 <tr>
    <td>Quantity</td>
    <td>
      <label for="textfield"></label>
      <input name="qty" type="text" class="txt_01" id="qty" />
    </td>
  </tr>
  
 
   <tr>
    <td>&nbsp;</td>
    <td>
      <input type="submit" name="button" id="button" value="Submit" class="sbt_01" 
	  onClick="return valForm();"/>
    </td>
  </tr>
  <tr>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
  </tr>
  
  
   <tr>
    <td>&nbsp;</td>
    <td>
      		   <input type="text" name="capt" value="<%=caption%>" size="40"  class="aler_text" readOnly/>

    </td>
  </tr>
  </table>

</form>


</div>
</div>

<div class="clear"></div>

</body>
</html>
