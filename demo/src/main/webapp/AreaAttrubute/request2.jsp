<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-08-30
  Time: 오전 10:28
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<%
  application.setAttribute("name",request.getParameter("name"));
  application.setAttribute("id",request.getParameter("id"));
%>
<body>
<form method="post" action="request3.jsp">
  <table border="1">
    <tr>
      <td colspan="2">
        Session 영역에 저장할 내용들
      </td>
    </tr>
    <tr>
      <td>address</td>
      <td><input type="text" name="address"></td>
    </tr>
    <tr>
      <td>email</td>
      <td><input type="text" name="email"></td>
    </tr>
    <tr>
      <td>tel</td>
      <td><input type="text" name="tel"></td>
    </tr>
    <tr>
      <td colspan="2">
        <input type="submit" value="전송">
      </td>
    </tr>
  </table>
</form>
</body>
</html>
