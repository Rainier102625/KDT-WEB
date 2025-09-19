<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-04
  Time: 오후 8:05
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="javax.naming.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.PrintWriter" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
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

    while(rs.next()){
      Pout.println("<h3>"+rs.getInt(1)+","+rs.getString(2)+"</h3>");
    }
  }catch (Exception e){
    Pout.println("<h3>레코드를 불러오는데 실패했습니다.</h3>");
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
