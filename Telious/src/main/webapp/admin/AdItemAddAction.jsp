<%-- 
    Document   : loginAction
    Created on : Feb 9, 2017, 4:01:21 PM
    Author     : BINI
--%>


<%@page language="java" import="java.sql.*,java.util.*" %>
<%@page import="com.telious.beans.Item"%> <%-- Step 1: import package getter/setter class--%>
<%@page import="com.telious.dao.ItemDAO"%>  <%-- Step 1: import package  business() class--%>

<%

Item item=new Item();// Step 2 : Create object of the class


String iname=request.getParameter("iname").toUpperCase().trim();
String iprice=request.getParameter("iprice").toUpperCase().trim();

float itprice=Float.parseFloat(iprice);

System.out.println("======action page========"+iname);
System.out.println("======action page========"+iprice);

item.setItemName(iname); //Step 3: setting values from jsp to setter/getter class
item.setItemPrice(itprice);//Step 3: setting values from jsp to setter/getter class

boolean checkFlag=ItemDAO.getItem(item); //Step 5: calling  from business class using setter/getter class for getting getter values



// You need to pass the object of the getter/setter class eg: psgs from here. Otherwise you
//need to create an object of setter/getter class in the business class. In that case default construtor
// of the getter/setter class will invoke and assign '\000\' values to private variables. We need
//already set values , not the null value. so you must pass object of the getter/setter class from 
//here.


if(checkFlag){
  
    response.sendRedirect("AdItemAdd.jsp?v=1");  
}
else{
	
	 boolean inFlag=ItemDAO.insertItem(item);
    if(inFlag){
        System.out.println("inFlag  "+inFlag);
         response.sendRedirect("AdItemAdd.jsp?v=2");  
    }
    else {
         response.sendRedirect("AdItemAdd.jsp?v=3");  
    }
}



%>

