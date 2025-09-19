<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-05
  Time: 오후 2:56
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    session.invalidate();

    response.sendRedirect("loginForm.jsp");
%>
<html>
<head>
    <title>Title</title>
</head>
<body>

</body>
</html>
