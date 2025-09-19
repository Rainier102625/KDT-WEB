<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-05
  Time: 오전 10:30
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% request.setCharacterEncoding("UTF-8"); %>
<html>
<head>
    <title>Login</title>
    <meta charset="UTF-8">
</head>
<body>
<h1 text-align = "center">Login창</h1>
<form action = "loginProcess.jsp" method = "POST">
<div>
    <input type="text" name="id" placeholder="id" />
    <input type="password" name="password" placeholder="Password" />
    <button type = "submit">Login</button>
    <br>
    <span id = "matchError" class="error">
        <%
            String matchError = (String) request.getAttribute("matchError");
            if (matchError != null){
        %>
                        <%=matchError%>
                        <%
                            }
                        %>
    </span>
    <br>
    <a href = "JoinForm.jsp">회원가입</a>
</div>
</form>
</body>
</html>
