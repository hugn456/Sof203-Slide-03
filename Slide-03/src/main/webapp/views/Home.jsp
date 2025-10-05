<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!-- import library -->
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>


<% 

Object user = session.getAttribute("user");

System.out.println(user); 

%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>
</head>
<body>

<!--  Rẽ nhánh -->
<c:if test="${condition=='1'}"> Giao diện </c:if>
<br>

<!--  Lựa chọn -->
<c:choose>
<c:when test="${condition == '2'}"> Giao diện 1 </c:when>
<c:when test="${condition == '3'}"> Giao diện 2 </c:when>
<c:otherwise> Giao diện khác </c:otherwise>
</c:choose>
<br>

<!--  Vòng lập -->
<p> Giao diện của mỗi item</p>
<c:forEach items= "${items}" var= "item">
   ${item} 
</c:forEach>

<c:forEach var="item" items="${list}">
<li>item</li>
</c:forEach>

<c:forEach var="entry" items="${map}">
<li> ${entry.key} = ${entry.value}   </li>
</c:forEach>
<br>

<!-- Tạo attribute -->
<c:set var= "message" value="Hello Vietnam" />

<!-- Vòng lập các thành phần của 1 chuỗi -->
<!-- delims ="delimiter"  -->
<c:forTokens items="${message}" delims ="delimiter" var= "item">
 <p> ${item} </p>
</c:forTokens>  
<br>

<!-- delims =" "  -->
<c:forTokens items="${message}" delims =" " var= "item">
 <p> ${item} </p>
</c:forTokens> 
<br>

<!-- Xóa attribute -->
<c:remove var="message" />

<!-- Tạo URI từ ServletPath -->
<c:url value="/" var="servletUri"/>
<p>Servlet URI: ${servletUri}</p>

<!--  sessionScope -->
<c:if test="${!empty sessionScope.user}">
<h1> Welcome, ${sessionScope.user.fullname} </h1>
<br>
</c:if>

<!-- Select -->
<p>Select</p>
<select>
<c:forTokens var="blood" items="A B AB O" delims= " ">
<option> ${blood} </option>
</c:forTokens>
</select>
<br>
<!-- radio -->
<p>Radio</p>
<c:forTokens var="blood" items="A B AB O" delims=" ">
<label> <input type="radio"/> ${blood} </label>
</c:forTokens>

<!-- table -->
<table border ="1" >
<tr> 
<th> Index </th>
<th> Count </th>
<th> First </th>
<th> Last </th>
</tr>
<!-- varStatus -->
<c:forTokens items="A B C D" delims=" " varStatus="vs">
<tr>
<th> ${vs.index}  </th>
<th> ${vs.count} </th>
<th> ${vs.first} </th>
<th> ${vs.last} </th>
</tr>
</c:forTokens>
</table>
<br>

<!-- use format date -->
<p> Format date</p>
<!-- Create a Date object -->
<jsp:useBean id="now" class="java.util.Date" />

<!-- Format the current date using default format -->
<h3><fmt:formatDate value="${now}" /></h3>

<!-- Format the current date using a custom pattern -->
<h3><fmt:formatDate value="${now}" pattern="EEE, dd-MM-yyyy" /></h3>

<hr>

<!-- Format the time in milliseconds as a number -->
<h3><fmt:formatNumber value="${now.time}" pattern="#,###.00" /></h3>

<!-- use functions -->
<!-- basic function -->
<c:set value="Việt nam đẹp lắm anh chị em ơi" var="s" />
<h3>${s}</h3>
<ul>
<li> ${fn:toUpperCase(s)} </li>
<li> ${fn:length(s)} </li>
<li> ${fn:substring(s,10,20)} </li>
<li> ${fn:substringAfter(s, 'đẹp')} </li>
<li> ${fn:contains(s,'đẹp')} </li>
</ul>

<!-- split function -->
<!-- Set a string variable -->
<c:set var="s" value="Việt nam đẹp lắm anh chị em ơi" />

<!-- Check if the string contains 'Việt nam' -->
<c:if test="${fn:contains(s, 'Việt nam')}">
 <p>Biến s có chứa chữ 'Việt nam'</p>
</c:if>

<!-- Split the string by spaces and display each word -->
<ul>
 <c:forEach items="${fn:split(s, ' ')}" var="item">
   <li>${item}</li>
 </c:forEach>
</ul>


</body>
</html>