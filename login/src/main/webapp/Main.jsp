<%@ page import="java.io.PrintWriter" %><%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-05
  Time: 오전 10:31
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String id = (String) session.getAttribute("id");
    String name = (String) session.getAttribute("name");
    boolean admin = (boolean) session.getAttribute("admin");
%>
<html>
<head>
    <title>Title</title>
</head>
<body>
<h1>환영합니다.</h1>
<hr>
<a href="Member_into.jsp">내 정보 확인</a>
<%
    PrintWriter Pout = response.getWriter();
    if (admin){
%>
<a href='Member_list.jsp'>멤버 리스트</a>
<a href='Member_delete.jsp'>멤버 삭제</a>
<%
    }
%>
<br>
<a href="logout.jsp">로그아웃</a>
</body>
</html>
