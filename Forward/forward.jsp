<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-08-27
  Time: 오후 2:17
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>forward</title>
</head>
<body>
<h1>forward, sendRedirect 테스트</h1>
<br>

<form action="second.jsp" method="post">
  <p>forward action : <input type = "text" name = "name">
    <button name = "check" type="submit">확인</button></p>
</form>

<form action="second2.jsp" method="post">
  <p>Redirect action : <input type = "text" name = "name">
      <button name = "" type = "submit">확인</button></p>
</form>

<form action="second3.jsp" method="post">
    <p>Redirect(ft. addData) action : <input type = "text" name = "name">
        <button name = "" type = "submit">확인</button></p>
</form>

<form action="second6.jsp" method="post">
    <p>400 action : <input type = "text" name = "name">
        <button name = "" type = "submit">확인</button></p>
</form>

<form action="second7.jsp" method="post">
    <p>401 action : <input type = "text" name = "name">
        <button name = "" type = "submit">확인</button></p>
</form>

<form action="second8.jsp" method="post">
    <p>403 action : <input type = "text" name = "name">
        <button name = "" type = "submit">확인</button></p>
</form>

<form action="second4.jsp" method="post">
    <p>404 action : <input type = "text" name = "name">
        <button name = "" type = "submit">확인</button></p>
</form>

<form action="second5.jsp" method="post">
    <p>500 action : <input type = "text" name = "name">
        <button name = "" type = "submit">확인</button></p>
</form>
</body>
</html>
