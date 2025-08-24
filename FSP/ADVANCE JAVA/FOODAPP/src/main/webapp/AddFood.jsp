<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <jsp:include page="Nav.jsp"></jsp:include>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ADD FOOD</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
<script>
	function initialize(){
		var hfid = document.getElementById("hfid");
		var hfname = document.getElementById("hfname);
		var hprice = document.getElementById("hprice");
		hfid.innerText = null;
		hfid.innerText = null;
		hfid.innerText = null;
	}
	function validateForm(){
		initialize();
		var fid=document.f1.fid.value;
		var fid=document.f1.fname.value;
		var fid=document.f1.price.value;
		
		if(fid.length<1){
			//alert("FID REQUIRED");
			var hfid = document.getElementById(hfid);
			hfid.innerText="FOOD ID CAN'T BLANK";
			isValid=false;
		}
		if(fname.length<1){
			//alert("FNAME REQUIRED");
			var hfname = document.getElementById(hfname);
			hfname.innerText="FOOD NAME CAN'T BLANK";
			isValid=false;
		}
		if(price.length<1){
			//alert("PRICE REQUIRED");
			var hprice = document.getElementById(hfprice);
			hprice.innerText="PRICE CAN'T BLANK";
			isValid=false;
		}
		return isValid;
	}
</script>
</head>
<body>
	<div style="border: 2px solid black; margin: 50px auto; width: 30%; text-align: center;border-radius: 10px">
		<h2 class="text-success">ADD FOOD</h2>
		<form name="f1" action="FoodAddServe" method="post" onsubmit="return validateForm()">
			<input type="text" class="form-control" name="fid" placeholder="ENTER THE FOOD ID"/>
			<h6 id="hfid" class="text-danger"></h6>
			<input type="text" class="form-control" name="fname" placeholder="ENTER THE FOOD NAME"/>
			<h6 id="hfname" class="text-danger"></h6>
			<input type="text" class="form-control" name="price" placeholder="ENTER THE FOOD PRICE"/>
			<h6 id="hprice" class="text-danger"></h6>
			
			<input style="margin: 5px auto" class="btn btn-outline-success" type="submit" value="ADD"/>
		</form>
	</div>
</body>
</html>