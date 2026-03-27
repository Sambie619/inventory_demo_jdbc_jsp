<%@page language="java" import="java.sql.*,java.util.*" %>
<%@page import="com.telious.dao.ItemDAO"%>  <%-- Step 1: import package getter/setter class--%>
<%@page import="com.telious.beans.Item"%>  <%-- Step 1: import package getter/setter class--%>


<%
    String id=request.getParameter("id");	
	System.out.println("---id----"+id);	
	
	
	Item item=new Item();// Step 2 : Create object of the class
	item.setItemId(Integer.parseInt(id));	
	
	boolean flag=ItemDAO.deleteItem(item);
	
	 
	   if(flag){    
        	response.sendRedirect("AdItemVED.jsp?v=5");
        }   
       else{
        	response.sendRedirect("AdItemVED.jsp?v=3");
        }
	
%>


