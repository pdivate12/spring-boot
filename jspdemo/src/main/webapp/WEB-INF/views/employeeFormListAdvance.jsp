<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head>
    <title>Employee Management</title>

    <script>
        function validateForm() {

            let empno = document.getElementById("empno").value.trim();
            let empname = document.getElementById("empname").value.trim();
            let empcity = document.getElementById("empcity").value.trim();

            if(empno == ""){
                alert("Employee Number is required");
                return false;
            }

            if(empname == ""){
                alert("Employee Name is required");
                return false;
            }

            if(empcity == ""){
                alert("Employee City is required");
                return false;
            }

            if(empname.length < 3){
                alert("Employee Name must be at least 3 characters");
                return false;
            }

            return true;
        }
    </script>

</head>

<body>

<h2>Employee Registration</h2>

<!-- Success message -->
<c:if test="${not empty successMsg}">
    <h3 style="color:green;">${successMsg}</h3>
</c:if>

<!-- Error message -->
<c:if test="${not empty errorMsg}">
    <h3 style="color:red;">${errorMsg}</h3>
</c:if>

<form action="saveEmployeeDetails" method="post" onsubmit="return validateForm()">

    <label>Employee No:</label>
    <input type="text" name="empno" id="empno">
    <br><br>

    <label>Employee Name:</label>
    <input type="text" name="empname" id="empname">
    <br><br>

    <label>Employee City:</label>
    <input type="text" name="empcity" id="empcity">
    <br><br>

    <input type="submit" value="Save Employee">

</form>

<hr>

<h2>Employee List</h2>

<!-- If list is empty -->
<c:if test="${empty employees}">
    <h3 style="color:red;">No Employees Found</h3>
</c:if>

<!-- If list is not empty -->
<c:if test="${not empty employees}">
    <table border="1" cellpadding="10">
        <tr>
            <th>Sr No</th>
            <th>Employee No</th>
            <th>Employee Name</th>
            <th>Employee City</th>
        </tr>

        <c:forEach var="e" items="${employees}" varStatus="st">
            <tr>
                <td>${st.count}</td>
                <td>${e.empno}</td>
                <td>${e.empname}</td>
                <td>${e.empcity}</td>
            </tr>
        </c:forEach>

    </table>
</c:if>

</body>
</html>