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
    String sql = "select * from member";
    PrintWriter Pout = response.getWriter();

    try{
        Context init = new InitialContext();
        DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
        conn = ds.getConnection();

        PreparedStatement pstmt = conn.prepareStatement(sql);
        ResultSet rs = pstmt.executeQuery();

        Pout.println("<h3>등록목록</h3><br>");
        Pout.println("<table border = '1' cellspacing = '0'>" +
                "<tr>" +
                "<td>" +
                "num" +
                "</td>" +
                "<td>" +
                "id" +
                "</td>" +
                "<td>" +
                "password" +
                "</td>" +
                "<td>" +
                "name" +
                "</td>" +
                "<td>" +
                "email" +
                "</td>" +
                "<td>" +
                "job" +
                "</td>" +
                "<td>" +
                "admin" +
                "</td>" +
                "</tr>");
        while(rs.next()){
            Pout.println("<tr>"+"<td>"+rs.getInt(1)+"</td>"+
                    "<td>"+rs.getString(2)+"</td>"+
                    "<td>"+rs.getString(3)+"</td>"+
                    "<td>"+rs.getString(4)+"</td>"+
                    "<td>"+rs.getString(5)+"</td>"+
                    "<td>"+rs.getString(6)+"</td>"+
                    "<td>"+rs.getString(7)+"</td>"+
                    "</tr>");
        }
        Pout.println("</table>");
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
</body>
</html>
