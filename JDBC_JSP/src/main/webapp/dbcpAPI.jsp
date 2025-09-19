<%@ page import="javax.naming.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="java.sql.*" %>

<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-04
  Time: 오후 5:06
  To change this template use File | Settings | File Templates.
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  Connection conn =null;

  try{
    Context init = new InitialContext();
    DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
    conn = ds.getConnection();

    System.out.println("<h3>연결되었습니다.</h3>");
  }catch (Exception e){
    System.out.println("<h3>연결에 실패했습니다.</h3>");
    e.printStackTrace();
  }
%>
<html>
<head>
</head>
<body>
</body>
</html>
