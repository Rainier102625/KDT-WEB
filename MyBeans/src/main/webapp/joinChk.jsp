<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-08-30
  Time: 오후 2:31
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8"%>
<jsp:useBean id="JoinBean" class = "com.example.mybeans.JoinBean" scope="request"/>
<jsp:setProperty name="JoinBean" property="*"/>
<% request.setCharacterEncoding("UTF-8"); %>
<html>
<head>
    <title>Title</title>
    <meta charset="UTF-8">
</head>
<body>
    <p><%=JoinBean.getId()%></p>
    <p><%=JoinBean.getPw()%></p>
    <p><%=JoinBean.getPwC()%></p>
    <p><%=JoinBean.getName()%></p>
    <p><%=JoinBean.getEmail()%></p>
    <p><%=JoinBean.getRSFNumber()%></p>
    <p><%=JoinBean.getRSSNumber()%></p>
    <%
        for(int i = 0; i< JoinBean.getHobby().length; i++) {
    %>
        <p><%=JoinBean.getHobby()[i]%></p>
    <%
        }
    %>
    <p><%=JoinBean.getTextareaMine()%></p>
    <p><%=JoinBean.getPostcode()%></p>
</body>
</html>
