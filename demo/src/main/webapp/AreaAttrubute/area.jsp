<%@ page import="java.util.Enumeration" %><%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-08-30
  Time: 오전 10:10
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<h2>영역과 속성 테스트</h2>
<br>
<table border="1">
    <tr>
        <td colspan="2">Application 영역에 저장된 내용들</td>
    </tr>
    <tr>
        <td>
            이름
        </td>
        <td>
            <%=application.getAttribute("name")%>
        </td>
    </tr>
    <tr>
        <td>
            아이디
        </td>
        <td>
            <%=application.getAttribute("id")%>
        </td>
    </tr>
</table>
<br>
<table border="1">
    <tr>
        <td colspan="2">Session 영역에 저장된 내용들</td>
    </tr>
    <tr>
        <td>
            address
        </td>
        <td>
            <%=session.getAttribute("address")%>
        </td>
    </tr>
    <tr>
        <td>
            tel
        </td>
        <td>
            <%=session.getAttribute("tel")%>
        </td>
    </tr>
    <tr>
        <td>
            email
        </td>
        <td>
            <%=session.getAttribute("email")%>
        </td>
    </tr>
    <%
        Enumeration e = session.getAttributeNames();
        while (e.hasMoreElements()){
            String attributeName = (String)e.nextElement();
            String attributeValue = (String)session.getAttribute(attributeName);

    %>

    <tr>
        <td>
            <%=attributeName%>
        </td>
        <td>
            <%=attributeValue%>
        </td>
    </tr>
    <%
        }
    %>
</table>
</body>
</html>
