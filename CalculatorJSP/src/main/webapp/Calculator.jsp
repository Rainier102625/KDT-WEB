<%@ page language="java" contentType="text/html; charset=EUC-KR"
         pageEncoding="EUC-KR"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=EUC-KR">
    <title>Servlet Test</title>
</head>
<body>
<h1 style="text-align: center;" >계산기</h1>
<hr>
<form action = "calculator" method = "POST">
    <div style="text-align: center;">
        <input type = "text" name = "x" size = "4">
        <select name = "operation">
        <option value = "+">+</option>
        <option value = "-">-</option>
        <option value = "*">*</option>
        <option value = "/">/</option>
        </select>
        <input type = "text" name = "y" size = "4">
        <button type = "submit" value = "계산" >계산</button>
        <button type = "reset" value = "다시입력">다시입력</button>
    </div>
</form>
</body>
</html>
