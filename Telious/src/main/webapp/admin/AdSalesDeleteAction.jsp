<%@page language="java" import="java.sql.*,java.util.*" %>
<%@page import="com.telious.beans.Sales"%> <%-- Step 1: import package getter/setter class--%>
<%@page import="com.telious.dao.SalesDAO"%>  <%-- Step 1: import package  business() class--%>


<%
    String id=request.getParameter("id");	
	System.out.println("---id----"+id);	
	
	
	Sales sale=new Sales();// Step 2 : Create object of the class
	sale.setSalesId(Integer.parseInt(id));
	
	boolean flag=SalesDAO.deleteOrder(sale);
	
	 
	   if(flag){    
        	response.sendRedirect("AdSalesDelete.jsp?v=5");
        }   
       else{
        	response.sendRedirect("AdSalesDelete.jsp?v=3");
        }
	
%>


