<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-08-27
  Time: 오후 3:40
  To change this template use File | Settings | File Templates.
--%>
<%
  response.sendRedirect("end.jsp?name=" + request.getParameter("name") + "&tel=010-0000-0000");
%>