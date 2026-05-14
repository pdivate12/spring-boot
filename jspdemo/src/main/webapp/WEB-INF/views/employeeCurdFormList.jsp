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
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<script>
function openEditPopup(empno) {

    $.ajax({
        url: "editEmployee",
        type: "GET",
        data: { empno: empno },

        success: function(data) {

            $("#edit_empno").val(data.empno);
            $("#edit_empname").val(data.empname);
            $("#edit_empcity").val(data.empcity);

            $("#editModal").show();
        },

        error: function() {
            alert("Error fetching employee data");
        }
    });
}
function updateEmployee() {

    let emp = {
        empno: $("#edit_empno").val(),
        empname: $("#edit_empname").val(),
        empcity: $("#edit_empcity").val()
    };

    $.ajax({
        url: "updateEmployee",
        type: "POST",
        contentType: "application/json",
        data: JSON.stringify(emp),

        success: function(response) {

            $("#msg").html("Updated Successfully!");

            setTimeout(() => {
                $("#editModal").hide();
                location.reload(); // optional: better is row update
            }, 800);
        },

        error: function() {
            $("#msg").html("Update failed");
        }
    });
}
function closePopup() {
    $("#editModal").hide();
}
</script>

</head>

<body>

<h2>Employee Registration</h2>

<c:if test="${not empty successMsg}">
    <h3 style="color:green;">${successMsg}</h3>
</c:if>

<c:if test="${not empty errorMsg}">
    <h3 style="color:red;">${errorMsg}</h3>
</c:if>

<!-- If editEmployee is present then update mode else save mode -->
<c:choose>

    <c:when test="${not empty editEmployee}">
        <h3>Update Employee</h3>

        <form action="updateEmployee" method="post" onsubmit="return validateForm()">

            Employee No:
            <input type="text" name="empno" id="empno" value="${editEmployee.empno}" readonly>
            <br><br>

            Employee Name:
            <input type="text" name="empname" id="empname" value="${editEmployee.empname}">
            <br><br>

            Employee City:
            <input type="text" name="empcity" id="empcity" value="${editEmployee.empcity}">
            <br><br>

            <input type="submit" value="Update Employee">
        </form>

    </c:when>

    <c:otherwise>
        <h3>Add Employee</h3>

        <form action="saveEmployeeCurd" method="post" onsubmit="return validateForm()">

            Employee No:
            <input type="text" name="empno" id="empno">
            <br><br>

            Employee Name:
            <input type="text" name="empname" id="empname">
            <br><br>

            Employee City:
            <input type="text" name="empcity" id="empcity">
            <br><br>

            <input type="submit" value="Save Employee">
        </form>
    </c:otherwise>

</c:choose>

<hr>

<h2>Employee List</h2>

<c:if test="${empty employees}">
    <h3 style="color:red;">No Employees Found</h3>
</c:if>

<c:if test="${not empty employees}">
    <table border="1" cellpadding="10">
        <tr>
            <th>Sr No</th>
            <th>Employee No</th>
            <th>Employee Name</th>
            <th>Employee City</th>
            <th>Action</th>
        </tr>

        <c:forEach var="e" items="${employees}" varStatus="st">
            <tr>
                <td>${st.count}</td>
                <td>${e.empno}</td>
                <td>${e.empname}</td>
                <td>${e.empcity}</td>

                <td>
                  <a href="editEmployee?empno=${e.empno}">Edit</a>
                 
                    |
                    <a href="deleteEmployee?empno=${e.empno}"
                       onclick="return confirm('Are you sure you want to delete?')">
                        Delete
                    </a>
                </td>
            </tr>
        </c:forEach>

    </table>
</c:if>


</body>
</html>
