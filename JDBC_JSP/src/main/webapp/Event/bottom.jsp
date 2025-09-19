<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-04
  Time: 오후 8:17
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
    String sql = "select * from student";
    PrintWriter Pout = response.getWriter();

    try{
        Context init = new InitialContext();
        DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
        conn = ds.getConnection();

        PreparedStatement pstmt = conn.prepareStatement(sql);
        ResultSet rs = pstmt.executeQuery();

        Pout.println("<h3>등록목록</h3><br>");
        while(rs.next()){
            Pout.println("<p>"+rs.getInt(1)+":"+rs.getString(2)+" , "+rs.getString(3)+"</p>");
        }
    }catch (Exception e){
        Pout.println("<p>레코드가 등록의 실패 했습니다.</p>");
        e.printStackTrace();
    }
%>
<html>
<head>
</head>
<body>
</body>
</html>
