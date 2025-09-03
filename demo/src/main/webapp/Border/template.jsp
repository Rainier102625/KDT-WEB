<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-08-30
  Time: 오전 11:09
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<table border="1">
  <tr>
    <td colspan="2">
      <jsp:include page="top.jsp"></jsp:include>
    </td>
  </tr>
  <tr>
    <td>
      <jsp:include page="left.jsp"></jsp:include>
    </td>
    <td>
      <%
        String pageName = request.getParameter("page");
        if (pageName == null) {
          pageName = "bestitem.jsp";
        }
      %>

      <jsp:include page="<%=pageName%>" />
    </td>
  </tr>
  <tr>
    <td colspan="2">
      <jsp:include page="bottom.jsp"></jsp:include>
      <p>${pageName}</p>
    </td>
  </tr>
</table>
</body>
</html>
