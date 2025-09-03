<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-03
  Time: 오후 5:39
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
</head>
<%
    request.setCharacterEncoding("UTF-8");
    String author = request.getParameter("author");
    String subject = request.getParameter("subject");
    String filename1 = request.getParameter("filename1");
    String filename2 = request.getParameter("filename2");
%>
<body>
<p>올린사람: <%=author%></p>
<p>제목: <%=subject%></p>
<p>파일명1:<a href="/upload/<%=filename1%>" download="<%=filename1%>"><%=filename1%></a></p>
<p>파일명2:<a href="/upload/<%=filename2%>" download="<%=filename2%>"><%=filename2%></a></p>
</body>
</html>
