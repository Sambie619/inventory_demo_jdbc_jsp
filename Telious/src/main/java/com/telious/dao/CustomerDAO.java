
package com.telious.dao;

import com.telious.beans.Customer;


import java.io.*;
import java.sql.*;
import java.util.ArrayList;


public class CustomerDAO {
    
    static Connection con=null;
    static PreparedStatement pst=null;
    static ResultSet rs;
    
  //------------------------START----------------------------------- 
 /**
 *
 * @author bini
 * @date : 02.23.2023
 * @version : 1.0
 * @purpose :Establish a new Database connection
 * @param :

 */
        
   public static Connection dbConnection()throws SQLException{
     
		try{
                        DBDAO.connect();
                        con=DBDAO.getDbCon();
		   
                }
		catch(ClassNotFoundException  e){
			 System.out.println("class not found e:"+e.getMessage()) ; 
		   }
		catch(SQLException e){
			System.out.println(e.getMessage());
		}
		return con;
	}
	

//------------------END-------------------------------------- 
    
    
     
  //------------------------START-----------------------------------   
   /**
   *
   * @author Bini
   * @Date 02.23.2023
   * @version 1.0
   * 
   */
    
    
   public static boolean insertCustomer( Customer customer)throws SQLException{//Step 6:  function here
       boolean flag=false; 
       con=dbConnection(); 
     
        try{
            pst=con.prepareStatement("insert into customer(cust_name,cust_address)values(?,?)");
            
            System.out.println("insert into customer(cust_name,cust_address)values(?,?)");
                     
        
		//Step 10: setting getter values to corresponding query
            pst.setString(1,customer.getCustName());//Step 7: calling getter() from getter/setter class
                //Step 10: setting getter values to corresponding 
            
            pst.setString(2,customer.getCustAddress());
          
            
            
            System.out.println("am here --------get  value---------"+customer.getCustName());
         
           pst.executeUpdate();
                flag=true;
            
        }
        catch(SQLException e){
            e.printStackTrace();
        }
        finally{ 
                    con.close();
                }
    
        return flag;
 } 
 //------------------------------------------END----------------------------------------
   
   /**
   *
   * @author Bini
   * @Date 02.23.2023
   * @version 1.0
   * 
   */
     
   public static boolean getCustomer(Customer customer)throws SQLException{//Step 6:  function here
       boolean flag=false; 
       con=dbConnection(); 
     
        try{
            pst=con.prepareStatement("select * from customer" 
                    + " where cust_name=? and cust_address=?");
            
            System.out.println("select * from customer" 
                    + " where cust_name=? and cust_address=?");
                     
            pst.setString(1,customer.getCustName());//Step 7: calling getter() from getter/setter class
		//Step 10: setting getter values to corresponding query
            pst.setString(2,customer.getCustAddress());//Step 7: calling getter() from getter/setter class
                //Step 10: setting getter values to corresponding   
            System.out.println("am here --------get  value---------"+customer.getCustName());
            System.out.println("am here --------get  value---------"+customer.getCustAddress()); 
            rs=pst.executeQuery();                
            while(rs.next()){
                
                flag=true;
            }
        }
        catch(SQLException e){
            e.printStackTrace();
        }
    
        finally{ 
                    con.close();
                }
		return flag;
 } 
    //----------------------------------------------------------------------------------------
   
   /**
   *
   * @author Bini
   * @Date 02.23.2023
   * @version 1.0
   * 
   */
   
    public static ArrayList<Customer> listCustomer()throws SQLException{
         ArrayList<Customer> customers=new ArrayList<Customer>();
          
         con=dbConnection();
         
          try{
            pst=con.prepareStatement("select * from customer");
            
            System.out.println("select * from customer");
                     
       
            rs=pst.executeQuery();                
            while(rs.next()){                
                 Customer customer=new Customer();
                 customer.setCustId(rs.getInt(1));                
                 customer.setCustName(rs.getString(2));
                 customer.setCustAddress(rs.getString(3));
                
	         customers.add(customer);
            }
        }
        catch(SQLException e){
            e.printStackTrace();
        }
           finally{
    	  con.close();
      }
    
        return customers;
         
    }
    //---------------------------------------------------------------------------------------------
    
    /**
    *
    * @author Bini
    * @Date 02.23.2023
    * @version 1.0
    * 
    */
    
    public static ArrayList<Customer>getCustomerDetails(Customer customer)throws SQLException {
    	//Step 6:  function here
        ArrayList<Customer> customers=new ArrayList<Customer>();
       
       con=dbConnection(); 
        
     
        try{
            pst=con.prepareStatement("select * from customer where cust_id=?");
            pst.setInt(1,customer.getCustId());
            rs=pst.executeQuery();                
            while(rs.next()){                
                 Customer cu=new Customer();
                 cu.setCustId(rs.getInt(1));               
                 cu.setCustName(rs.getString(2));
                 cu.setCustAddress(rs.getString(3));		
	         customers.add(cu);
            }
        }
        catch(SQLException e){
            e.printStackTrace();
        }
         finally{
    	  con.close();
      }
    
        return customers;
 }
     //-----------------------------------START--------------------------------------
    
    /**
    *
    * @author Bini
    * @Date 02.23.2023
    * @version 1.0
    * 
    */
   
   public static boolean updateCustomer( Customer customer)throws SQLException{//Step 6:  function here
       boolean flag=false; 
       con=dbConnection(); 
     
        try{
            pst=con.prepareStatement("update customer set cust_name=?, cust_address=? where cust_id=?");
            System.out.println("hello------------------------------------------------------");
            System.out.println("update customer set cust_name=?, cust_address=? where cust_id=?");
         
          
		//Step 10: setting getter values to corresponding query
           pst.setString(1,customer.getCustName());//Step 7: calling getter() from getter/setter class
                //Step 10: setting getter values to corresponding   
           pst.setString(2,customer.getCustAddress());//Step 7: calling getter() from getter/setter class
           
           pst.setInt(3,customer.getCustId());//Step 7: calling getter() from getter/setter class
          
           pst.executeUpdate();
           
              System.out.println("am here..........................................");
                flag=true;
            
        }
        catch(SQLException e){
            e.printStackTrace();
        }
         finally{ 
                    con.close();
                }
		
        return flag;
 } 
 //------------------------------------------END---------------------------------------- 
   
   /**
   *
   * @author Bini
   * @Date 02.23.2023
   * @version 1.0
   * 
   */
   
   public static boolean deleteCustomer ( Customer customer)throws SQLException
   {
        boolean flag=false; 
       con=dbConnection(); 
       
        try{
            pst=con.prepareStatement("delete from customer where cust_id=?");
            
            System.out.println("delete from customer where cust_id=?");
                     
           
               pst.setInt(1,customer.getCustId());//Step 7: calling getter() from getter/setter class
               
          
           pst.executeUpdate();
                flag=true;
            
        }
        catch(SQLException e){
            e.printStackTrace();
        }
         finally{ 
                    con.close();
                }
		
        return flag;
   }
   
   //--------------------------------------END-------------------------------------------------
}
