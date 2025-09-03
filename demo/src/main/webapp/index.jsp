<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>request폼</title>
    <script language="JavaScript">
        document.cookie = "test-OK."
    </script>
</head>
<body>
<h1 style="text-align: center">request 테스트폼</h1>
<hr>
<form action = "result.jsp" method = "POST">
    <div style="text-align: center">
        <table border="1" cellspacing="0">
            <tr>
                <td>
                    이름
                </td>
                <td colspan="2">
                    <input type = "text" name="name">
                </td>
            </tr>
            <tr>
                <td>
                    직업
                </td>
                <td colspan="2">
                    <select name = "job">
                        <option value = "무직">무직</option>
                        <option value = "학생">학생</option>
                        <option value = "직장인">직장인</option>
                    </select>
                </td>
            </tr>
            <tr>
                <td>
                    관심분야
                </td>
                <td colspan="2">
                    <input type="checkbox" name="hobby" value="정치">정치
                    <input type="checkbox" name="hobby" value="사회">사회
                    <input type="checkbox" name="hobby" value="정보통신">정보통신
                </td>
            </tr>
            <tr>
                <td colspan="3">
                    <button type = "submit" value = "계산" >계산</button>
                    <button type = "reset" value = "다시입력">다시입력</button>
                </td>
            </tr>
        </table>
    </div>
</form>
</body>
</html>