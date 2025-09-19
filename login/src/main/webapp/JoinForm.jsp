<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-05
  Time: 오전 10:30
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<html>
<head>
</head>
<body>
<form action="JoinProcess.jsp" method="post">
    <center>
        <table border="1" cellspacing="0" style="height:80%; width:80%">
            <tr>
                <td colspan="2" text-align="center">
                    회원가입 폼
                </td>
            </tr>
            <tr>
                <td>
                    ID
                </td>
                <td>
                    <input type ="text" name="id" pattern="[a-z0-9]{4,10}" required>
                    <span id="id_error" class="error">
                        <%
                            String idError = (String) request.getAttribute("idError");
                            if (idError != null){
                        %>
                        <%=idError%>
                        <%
                            }
                        %>
                    </span>
                </td>
            </tr>
            <tr>
                <td>
                    Password
                </td>
                <td>
                    <input type ="password" name="password" pattern="[a-zA-Z0-9]{8,12}" required>
                    <%
                        String passwordError = (String) request.getAttribute("passwordError");
                        if (passwordError != null){
                    %>
                    <%=passwordError%>
                    <%
                        }
                    %>
                </td>
            </tr>
            <tr>
                <td>
                    이름
                </td>
                <td>
                    <input type ="text" name="name" pattern="[a-zA-Z가-힣]{0,20}" required>
                    <%
                        String nameError = (String) request.getAttribute("nameError");
                        if (nameError != null){
                    %>
                    <%=nameError%>
                    <%
                        }
                    %>
                </td>
            </tr>
            <tr>
                <td>
                    Email
                </td>
                <td>
                    <input type ="text" name="email">
                </td>
            </tr>
            <tr>
                <td>
                    하는 일
                </td>
                <td>
                    <input type ="text" name="job">
                </td>
            </tr>
            <tr>
                <td colspan="2">
                    <button type="submit" name="submit">제출</button>
                    <button type="reset">다시 입력</button>
                    <br>
                    <%
                        String error = (String) request.getAttribute("error");
                        if (error != null){
                    %>
                    <%=error%>
                    <%
                        }
                    %>
                </td>

            </tr>
        </table>
    </center>
</form>
</body>
</html>
