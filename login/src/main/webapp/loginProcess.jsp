<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-05
  Time: 오전 10:30
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="javax.naming.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.PrintWriter" %>
<%
  request.setCharacterEncoding("UTF-8");
  Connection conn = null;

  PrintWriter Pout = response.getWriter();

  ResultSet rs = null;

  PreparedStatement pstmt = null;

  String id = request.getParameter("id");

  String password = request.getParameter("password");

  String sql = "select id, name, admin from member where id = ? and password = ?";

  try{
    Context init = new InitialContext();
    DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
    conn = ds.getConnection();
    pstmt = conn.prepareStatement(sql);

    pstmt.setString(1,id);
    pstmt.setString(2,password);

    rs = pstmt.executeQuery();
    if (rs.next()) {
      String name = rs.getString("name");
      boolean admin = rs.getBoolean("admin");

      session.setAttribute("id",id);
      session.setAttribute("name",name);
      session.setAttribute("admin",admin);

      response.sendRedirect("Main.jsp");
    }else{
      request.setAttribute("matchError", "아이디가 올바르지 않습니다.");
      RequestDispatcher rd = request.getRequestDispatcher("loginForm.jsp");
      rd.forward(request, response);
      return;
    }
  }catch (Exception e){
    e.printStackTrace();
  }finally {
    // 자원 해제
    if (rs != null) rs.close();
    if (pstmt != null) pstmt.close();
    if (conn != null) conn.close();
  }
%>
<html>
<head>
</head>
<body>

</body>
</html>
