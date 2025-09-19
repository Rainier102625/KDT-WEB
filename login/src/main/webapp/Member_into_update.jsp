<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-05
  Time: 오후 4:23
  To change this template use File | Settings | File Templates.
--%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% request.setCharacterEncoding("UTF-8"); %>
<%@ page import="java.sql.Connection" %>
<%@ page import="javax.naming.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.PrintWriter" %>
<%
  Connection conn = null;

  PrintWriter Pout = response.getWriter();

  String id = request.getParameter("id");
  String password = request.getParameter("password");
  String name = request.getParameter("name");
  String email = request.getParameter("email");
  String job = request.getParameter("job");

  String sql = "update member set password = ? , name = ? , email = ? , job = ? where id = ?";

  try{
    Context init = new InitialContext();
    DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
    conn = ds.getConnection();
    PreparedStatement pstmt = conn.prepareStatement(sql);

    pstmt.setString(1,password);
    pstmt.setString(2,name);
    pstmt.setString(3,email);
    pstmt.setString(4,job);
    pstmt.setString(5,id);

    if((!password.equals(null) && password.length() >= 8 && password.length() <= 12)|| name.equals(null)){
      int result = pstmt.executeUpdate();
      if (result > 0) {
        Pout.println("<script>");
        Pout.println("alert('수정이 완료되었습니다.');");
        Pout.println("location.href = 'Member_into.jsp';");
        Pout.println("</script>");
        Pout.flush();
      } else {
        Pout.println("<script>");
        Pout.println("alert('수정이 실행되지 않습니다.');");
        Pout.println("history.back();");
        Pout.println("</script>");
        Pout.flush();
      }
    }else{
      Pout.println("<script>");
      Pout.println("alert('비밀번호 또는 이름의 형식이 맞지 않습니다..');");
      Pout.println("history.back();");
      Pout.println("</script>");
      Pout.flush();
    }
  }catch (Exception e){
    Pout.println("<script>");
    Pout.println("alert('레코드 exception 에러.');");
    Pout.println("history.back();");
    Pout.println("</script>");
    Pout.flush();
    e.printStackTrace();
  }
%>
<html>
<head>
  <meta charset="UTF-8">
</head>
<body>
</body>
</html>
