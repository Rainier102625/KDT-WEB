<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-04
  Time: 오후 8:17
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
</head>
<body>
<center>
    <form action="EventEnroll.jsp" method="post">
        등록이름:
        <input type = "text" name = "name">
        email주소:
        <input type = "text" name = "email">
        <button type = "submit" name = "submit" value = "enroll" onclick = "alert('등록되었습니다.')">등록</button>
        <button type = "submit" name = "submit" value = "delete" onclick = "alert('삭제되었습니다.')">삭제</button>
        <button type = "submit" name = "submit" value = "nameUpdate" onclick = "alert('변경되었습니다.')">이름변경</button>
        <button type = "submit" name = "submit" value = "emailUpdate" onclick = "alert('변경되었습니다.')">이메일변경</button>
    </form>
</center>
</body>
</html>
