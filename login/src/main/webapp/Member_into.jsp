<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-05
  Time: 오전 10:31
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="javax.naming.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.PrintWriter" %>
<%
    Connection conn = null;
    String sql = "select * from member where id = ?";
    PrintWriter Pout = response.getWriter();
    String id = (String) session.getAttribute("id");
    String password = null;
    String name = null;
    String email = null;
    String job = null;
    try{
        Context init = new InitialContext();
        DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
        conn = ds.getConnection();

        PreparedStatement pstmt = conn.prepareStatement(sql);

        pstmt.setString(1,id);

        ResultSet rs = pstmt.executeQuery();

        Pout.println("<h3>내 정보</h3><br>");
        if(rs.next()){
            password = rs.getString("password");
            name = rs.getString("name");
            email = rs.getString("email");
            job = rs.getString("job");
        }
    }catch (Exception e){
        Pout.println("<p>레코드가 등록의 실패 했습니다.</p>");
        e.printStackTrace();
    }
%>
<html>
<head>
    <title>Title</title>
</head>
<body>
<form action="Member_into_update.jsp" method="post">
    <table>
        <tr>
            <td>
                아이디<input type="text" name = "id" value = "<%=id%>" readonly>
            </td>
        </tr>
        <tr>
            <td>
                비밀번호<input type="text" name = "password" value = "<%=password%>">
            </td>
        </tr>
        <tr>
            <td>
                이름<input type="text" name = "name" value = "<%=name%>">
            </td>
        </tr>
        <tr>
            <td>
                이메일<input type="text" name = "email" value = "<%=email%>">
            </td>
        </tr>
        <tr>
            <td>
                하는일<input type="text" name = "job" value = "<%=job%>">
            </td>
        </tr>
        <tr>
            <td>
                <button type = "submit">수정</button>
            </td>
        </tr>
    </table>
</form>
</body>
</html>
