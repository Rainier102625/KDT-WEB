<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-05
  Time: 오후 3:23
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

  String id = request.getParameter("id");

  PrintWriter Pout = response.getWriter();

  PreparedStatement pstmt = null;

  String sql = "delete from member where id = ?";

  int result = 0;

  try{
    Context init = new InitialContext();
    DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
    conn = ds.getConnection();
    pstmt = conn.prepareStatement(sql);

    pstmt.setString(1,id);

    result = pstmt.executeUpdate();


    if (result > 0) {
      // 삭제 성공 (result는 삭제된 행의 수를 반환)
      Pout.println("<script>");
      Pout.println("alert('정보가 삭제되었습니다.');");
      Pout.println("location.href = 'Member_delete.jsp';");
      Pout.println("</script>");
    } else{
      // 삭제 실패 (조건에 맞는 데이터가 없음)
      Pout.println("<script>");
      Pout.println("alert('정보가 삭제에 실패했습니다.');");
      Pout.println("history.back();");
      Pout.println("</script>");
    }
  }catch (Exception e){
    Pout.println("<script>");
    Pout.println("alert('Exception error');");
    Pout.println("history.back();");
    Pout.println("</script>");
    e.printStackTrace();
  }finally {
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
