<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">

<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<title>::. Telious Demo Project .::</title>
<link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/ddsmoothmenu.css" />
<link rel="stylesheet" type="text/css" href="css/ddsmoothmenu-v.css" />

<script type="text/javascript" src="js/jquery.min.js"></script>
<script type="text/javascript" src="js/ddsmoothmenu.js">

</script>
<script type="text/javascript" src="calendarDateInput.js">
</script>



<script type="text/javascript">

ddsmoothmenu.init({
	mainmenuid: "smoothmenu1", //menu DIV id
	orientation: 'h', //Horizontal or vertical menu: Set to "h" or "v"
	classname: 'ddsmoothmenu', //class added to menu's outer DIV
	//customtheme: ["#1c5a80", "#18374a"],
	contentsource: "markup" //"markup" or ["container_id", "path_to_menu_file"]
})

ddsmoothmenu.init({
	mainmenuid: "smoothmenu2", //Menu DIV id
	orientation: 'v', //Horizontal or vertical menu: Set to "h" or "v"
	classname: 'ddsmoothmenu-v', //class added to menu's outer DIV
	//customtheme: ["#804000", "#482400"],
	contentsource: "markup" //"markup" or ["container_id", "path_to_menu_file"]
})

</script>
<script language="javascript">
	document.onmousedown=disableclick;
	status="Welcome to Demo Project";
	function disableclick(event)
	{
	  if(event.button==2)
	   {
		 alert(status);
		 return false;    
	   }
	}
</script>


 <script type = "text/javascript" >
   function preventBack()
   {
       window.history.forward();
   }
    setTimeout("preventBack()", 0);
    window.onunload=function(){null};
</script>
</head>

<body>

<div class="container">

<div class="header">
<div class="logo"><span class="style5"></span><!--<img src="images/logo.png" width="456" height="103"/> --> </div>
  
   <table width="100%" border="0" align="center" cellpadding="0" cellspacing="0">
 
</table>
</div>

<div class="menu_cntr">

<div id="smoothmenu1" class="ddsmoothmenu">
<ul>

<li><a href="AdHome.jsp">Homepage</a></li>

 
 <li><a href="#">Item</a>
				<ul> 
					<li><a href="AdItemAdd.jsp?v=0">Add</a></li>  
					<li><a href="AdItemVED.jsp?v=0">View/Edit/Delete</a></li>    
			    </ul>
</li>
<li><a href="#">Customer</a>
				<ul> 
					<li><a href="AdCustomerAdd.jsp?v=0">Add</a></li>  
					<li><a href="AdCustomerVED.jsp?v=0">View/Edit/Delete</a></li>    
			    </ul>
</li>
		  
<li><a href="#">Sale</a>
				<ul> 
					<li><a href="AdSalesAdd.jsp?v=0">Add</a></li>  
					<li><a href="AdSalesDelete.jsp?v=0">Delete</a></li>    
			    </ul>
</li>	  


		
<li><a href="AdSalesReportBill.jsp">Sales Reports</a>
 
</li>

</ul>
<br style="clear: left" />
</div>
</div>