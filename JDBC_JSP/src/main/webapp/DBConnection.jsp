<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-04
  Time: 오후 7:23
  To change this template use File | Settings | File Templates.
--%>
<%@ page import="java.sql.Connection" %>
<%@ page import="javax.naming.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.PrintWriter" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  Connection conn =null;
  String sql = "insert into student(num, name)values (6,'홍길동')";
  PrintWriter x = response.getWriter();

  try{
    Context init = new InitialContext();
    DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
    conn = ds.getConnection();
    Statement stmt = conn.createStatement();

    int result = stmt.executeUpdate(sql);
    if(result != 0){
      x.println("<h3>레코드가 등록 되었습니다.</h3>");
    }
  }catch (Exception e){
    x.println("<h3>레코드가 등록의 실패 했습니다.</h3>");
    e.printStackTrace();
  }
%>
<html>
<head>
</head>
<body>

</body>
</html>
