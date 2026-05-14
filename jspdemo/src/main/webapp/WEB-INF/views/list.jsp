<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<h2>Names List</h2>

<c:forEach var="n" items="${namesList}">
    <p>${n}</p>
</c:forEach>