<%-- 
    Document   : add customer
    Created on : 2.28.2023
    Author     : BINI
--%>


<%@page language="java" import="java.sql.*,java.util.*" %>
<%@page import="com.telious.beans.Customer"%> <%-- Step 1: import package getter/setter class--%>
<%@page import="com.telious.dao.CustomerDAO"%>  <%-- Step 1: import package  business() class--%>

<%

Customer customer=new Customer();// Step 2 : Create object of the class



String cname=request.getParameter("cname").toUpperCase().trim();
String caddress=request.getParameter("caddress").toUpperCase().trim();




System.out.println("======action page========"+cname);
System.out.println("======action page========"+caddress);




customer.setCustName(cname);
customer.setCustAddress(caddress);

//Step 3: setting values from jsp to setter/getter class
//Step 3: setting values from jsp to setter/getter class

boolean checkFlag=CustomerDAO.getCustomer(customer);//Step 5: calling  from business class using setter/getter class for getting getter values



// You need to pass the object of the getter/setter class eg: psgs from here. Otherwise you
//need to create an object of setter/getter class in the business class. In that case default construtor
// of the getter/setter class will invoke and assign '\000\' values to private variables. We need
//already set values , not the null value. so you must pass object of the getter/setter class from 
//here.




if(checkFlag){
   
    response.sendRedirect("AdCustomerAdd.jsp?v=1");  
}
else{
	boolean inFlag=CustomerDAO.insertCustomer(customer);
    if(inFlag){
        
         response.sendRedirect("AdCustomerAdd.jsp?v=2");  
    }
    else{
         response.sendRedirect("AdCustomerAdd.jsp?v=3");  
    }
}



%>

