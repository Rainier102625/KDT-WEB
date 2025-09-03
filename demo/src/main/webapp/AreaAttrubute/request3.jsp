<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-08-30
  Time: 오전 10:37
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<%
  session.setAttribute("address",request.getParameter("address"));
  session.setAttribute("email",request.getParameter("email"));
  session.setAttribute("tel",request.getParameter("tel"));
%>
<body>
<h2>영역과 속성 테스트</h2>
<h4>${name}님의 정보가 모두 저장되었습니다.</h4>
<a href="area.jsp">확인하러가기</a>
</body>
</html>
