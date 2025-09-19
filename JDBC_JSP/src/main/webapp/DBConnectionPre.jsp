<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-04
  Time: 오후 7:37
  To change this template use File | Settings | File Templates.
--%>
<%@ page import="java.sql.Connection" %>
<%@ page import="javax.naming.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.PrintWriter" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  Connection conn = null;
  String sql = "insert into student(num, name)values (?, ?)";
  PrintWriter x = response.getWriter();

  String[] name = {"조대원","김도윤","손성훈","김서연"};

  try{
    Context init = new InitialContext();
    DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
    conn = ds.getConnection();
    PreparedStatement pstmt = conn.prepareStatement(sql);

    for(int i = 7;i<=10;i++){
      pstmt.setInt(1,i);
      pstmt.setString(2,name[i-7]);
      if(pstmt.executeUpdate()!= 0){
        x.println("<h3>"+i+"번째 레코드가 등록 되었습니다.</h3>");
      }
    }
  }catch (Exception e){
    x.println("<h3>레코드가 등록의 실패 했습니다.</h3>");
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
