<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-08-27
  Time: 오후 2:25
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<% request.setCharacterEncoding("UTF-8"); %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<h2>결과
</h2>
<br>
<p>
지금 보이는 화면은 end.jsp에서 출력한 결과 입니다.
</p>
  이름:<%=
     request.getParameter("name")
  %>
  전화번호:<%=
    request.getParameter("tel")
  %>
</body>
</html>
