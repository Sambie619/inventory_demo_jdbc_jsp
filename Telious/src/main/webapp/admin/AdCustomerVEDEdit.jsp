
<%@page import="java.util.ArrayList"%>
<%@page import="com.telious.beans.Customer"%> <%-- Step 1: import package getter/setter class--%>
<%@page import="com.telious.dao.CustomerDAO"%>  <%-- Step 1: import package  business() class--%>
<%@ include file="AdHeader.jsp" %>






<%

String t=request.getParameter("t");
System.out.println("t------------"+t);
String id=request.getParameter("id");
int id1=Integer.parseInt(id);

%>



<script>

function valForm()
{
       
		
		
		if(document.form.cname.value=="")
        {
                alert("Enter Name");
				document.form.cname.focus();
				return false;
		}		
		if(document.form.caddress.value=="")
        {
                alert("Enter Address");
				document.form.caddress.focus();
				return false;
		}		
		
		
	var vid=document.form.id.value;
	
	document.form.action="AdCustomerVEDEditAction.jsp?id="+vid;	
	document.form.submit();
}
function deleteData()
{
	var vid=document.form.id.value;
	//alert(vid);
	document.form.action="AdCustomerVEDDeleteAction.jsp?id="+vid;	
	document.form.submit();
}


function hideCaption()
{
	document.form.capt.value="";
}
</script>



<div class="login_outer" onClick="hideCaption();">
<div class="cnt">
<h1>CUSTOMER -EDIT </h1>

<form id="form" name="form" method="post" action="AdCustomerVEDEditAction.jsp">

<table width="628" border="0" cellspacing="6" cellpadding="6">

<%
if(t.equals("e")){
 	

	Customer customer=new Customer();
	customer.setCustId(id1); //Step 3: setting values from jsp to setter/getter class
	  		
			ArrayList<Customer>cus =CustomerDAO.getCustomerDetails(customer);
			for(Customer cu : cus){

       


%>
 <tr>
    <td width="2"></td>
    <td width="329">
      <label for="textfield"></label>
      <input name="id" type="hidden" class="txt_01" id="id" value="<%=cu.getCustId()%>" />
    </td>
  </tr>

  
 
  
  <tr>
    <td>Customer Name</td>
    <td>
      <label for="text"></label>
      <input name="cname" type="text" class="txt_01" id="cname" value="<%=cu.getCustName()%>" />
    </td>
  </tr>
   <tr>
    <td>Address</td>
    <td>
      <label for="text"></label>
      <textarea  cols="50" rows="3" name="caddress"><%=cu.getCustAddress()%></textarea>
    </td>
  </tr>
 
  
  
  
  <tr>
    <td>&nbsp;</td>
    <td>
      <input type="submit" name="button" id="button" value="Edit" class="sbt_01" onClick=" return valForm();"/>
    </td>
  </tr>
  <tr>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
  </tr>
 
  <%}}
  else if(t.equals("d")){
	Customer customer=new Customer();
	customer.setCustId(id1); //Step 3: setting values from jsp to setter/getter class
	  		
			ArrayList<Customer> cus=CustomerDAO.getCustomerDetails(customer);
			for(Customer cu : cus){

                    
%>
  <tr>
    <td width="2"></td>
    <td width="329">
      <label for="textfield"></label>
      <input name="id" type="hidden" class="txt_01" id="id" value="<%=cu.getCustId()%>" />
    </td>
  </tr>

  
  
   <tr>
    <td>Customer Name</td>
    <td>
      <label for="text"></label>
      <input name="cname" type="text" class="txt_01" id="cname" value="<%=cu.getCustName()%>" />
    </td>
  </tr>
  
 <tr>
    <td>Address</td>
    <td>
      <label for="text"></label>
      <textarea cols="50" rows="3" name="caddress" ><%=cu.getCustAddress()%></textarea>
    </td>
  </tr>
  
 
  
   
 
<%}%>

  <tr>
    <td>&nbsp;</td>
    <td>
      <input type="submit" name="button" id="button" value="Delete" class="sbt_01" onClick=" return deleteData();"/>
    </td>
  </tr>
  <tr>
    <td>&nbsp;</td>
    <td>&nbsp;</td>
  </tr>
  
  <%}%>
  
 
  
  
  
  </table>

</form>





</div>
</div>
<div class="clear"></div>

</body>
</html>
