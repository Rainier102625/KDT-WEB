<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-08-30
  Time: 오전 10:22
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>request</title>
</head>
<body>
<h2>
    영역과 속성 테스트
</h2>
<form method="post" action="request2.jsp">
    <table border="1">
        <tr>
            <td colspan="2">
                Application 영역에 저장할 내용들
            </td>
        </tr>
        <tr>
            <td>이름</td>
            <td><input type="text" name="name"></td>
        </tr>
        <tr>
            <td>아이디</td>
            <td><input type="text" name="id"></td>
        </tr>
        <tr>
            <td colspan="2">
                <input type="submit" value="전송">
            </td>
        </tr>
    </table>
</form>
</body>
</html>
