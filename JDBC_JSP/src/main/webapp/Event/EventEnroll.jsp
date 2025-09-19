<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-04
  Time: 오후 8:11
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="javax.naming.*" %>
<%@ page import="javax.sql.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.io.PrintWriter" %>
<%
    String value = request.getParameter("submit");

    Connection conn = null;

    PrintWriter x = response.getWriter();

    String name = request.getParameter("name");

    String email = request.getParameter("email");

    if("enroll".equals(value)){
        String sql = "insert into student(name, email)values (?, ?)";

        try{
            Context init = new InitialContext();
            DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
            conn = ds.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setString(1,name);
            pstmt.setString(2,email);

            int result = pstmt.executeUpdate();
            if (result > 0) {
                System.out.println(result + "개의 행이 성공적으로 등록되었습니다.");
            } else {
                System.out.println("등록 데이터 형식이 맞지 않습니다.");
            }
        }catch (Exception e){
            x.println("<h3>레코드가 등록에 실패했습니다.</h3>");
            e.printStackTrace();
        }
    }else if("delete".equals(value)){
        String sql = "delete from student where name = ? and email = ?";

        try{
            Context init = new InitialContext();
            DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
            conn = ds.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setString(1,name);
            pstmt.setString(2,email);

            int result = pstmt.executeUpdate();
            if (result > 0) {
                // 삭제 성공 (result는 삭제된 행의 수를 반환)
                System.out.println(result + "개의 행이 성공적으로 삭제되었습니다.");
            } else {
                // 삭제 실패 (조건에 맞는 데이터가 없음)
                System.out.println("삭제할 데이터가 없습니다.");
            }
        }catch (Exception e){
            x.println("<h3>레코드가 삭제에 실패했습니다.</h3>");
            e.printStackTrace();
        }
    }else if("emailUpdate".equals(value)){
        String sql = "update student set email = ? where name = ?";

        try{
            Context init = new InitialContext();
            DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
            conn = ds.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setString(1,email);
            pstmt.setString(2,name);

            int result = pstmt.executeUpdate();
            if (result > 0) {
                System.out.println(result + "개의 행이 성공적으로 변경되었습니다.");
            } else {
                System.out.println("변경할 데이터가 없습니다.");
            }
        }catch (Exception e){
            x.println("<h3>레코드 변경에 실패했습니다.</h3>");
            e.printStackTrace();
        }
    }else if("nameUpdate".equals(value)){
        String sql = "update student set name = ? where email = ?";

        try{
            Context init = new InitialContext();
            DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
            conn = ds.getConnection();
            PreparedStatement pstmt = conn.prepareStatement(sql);

            pstmt.setString(1,name);
            pstmt.setString(2,email);

            int result = pstmt.executeUpdate();
            if (result > 0) {
                System.out.println(result + "개의 행이 성공적으로 변경되었습니다.");
            } else {
                System.out.println("변경할 데이터가 없습니다.");
            }
        }catch (Exception e){
            x.println("<h3>레코드 변경에 실패했습니다.</h3>");
            e.printStackTrace();
        }
    }
%>
<% request.setCharacterEncoding("UTF-8"); %>
<html>
<head>
</head>
<body>
<table border="0" style="width:100%">
    <tr>
        <td>
            <jsp:include page="top.jsp" />
            <hr>
    </tr>
    <tr>
        <td>
            <jsp:include page="middle.jsp" />
            <hr>
        </td>
    </tr>
    <tr>
        <td>
            <jsp:include page="bottom.jsp" />
        </td>
    </tr>
</table>
</body>
</html>
