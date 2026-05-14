<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head>
    <title>Employee List</title>
</head>
<body>

<h2>Employee List</h2>

<table border="1">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>City</th>
    </tr>

    <c:forEach var="s" items="${employees}">
        <tr>
            <td>${s.empno}</td>
            <td>${s.empname}</td>
            <td>${s.empcity}</td>
        </tr>
    </c:forEach>

</table>

<br>
<a href="employeeForm">Add New Employee</a>

</body>
</html>