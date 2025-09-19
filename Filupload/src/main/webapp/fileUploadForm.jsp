<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-03
  Time: 오후 5:38
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>

<body>
<form method="post" action="fileUpload.jsp" enctype="multipart/form-data">
    <table border="1" cellspacing="0">
        <tr>
            <td>
                올린사람:
            </td>
            <td><input type="text" name = "author"> </td>
        </tr>
        <tr>
            <td>
                제목:
            </td>
            <td><input type="text" name = "subject"> </td>
        </tr>
        <tr>
            <td>
                파일명1:
            </td>
            <td><input type="file" name = "filename1"> </td>
        </tr>
        <tr>
            <td>
                파일명2:
            </td>
            <td><input type="file" name = "filename2"> </td>
        </tr>
        <tr>
            <td colspan="2">
            <button type = "submit">전송</button>
            </td>
        </tr>
    </table>
</form>

</body>
</html>
