<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-05
  Time: 오전 10:56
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
    String idPattern = "[a-z0-9]{4,10}";

    if (id == null || !id.matches(idPattern)) {
        request.setAttribute("idError", "아이디는 4~10자의 영문 소문자와 숫자만 사용 가능합니다.");

        RequestDispatcher rd = request.getRequestDispatcher("JoinForm.jsp");
        rd.forward(request, response);
        return;
    }


    String password = request.getParameter("password");
    String passwordPattern = "[a-zA-Z0-9]{8,12}";
    if (password == null || !password.matches(passwordPattern)) {
        request.setAttribute("passwordError", "비밀번호는 8~12자의 영문과 숫자만 사용 가능합니다.");

        RequestDispatcher rd = request.getRequestDispatcher("JoinForm.jsp");
        rd.forward(request, response);
        return;
    }


    String name = request.getParameter("name");
    String namePattern = "[a-zA-Z가-힣]{0,20}";
    if (id == null || !id.matches(idPattern)) {
        request.setAttribute("nameError", "이름은 20자 이하의 한글과 영어만 사용 가능합니다.");

        RequestDispatcher rd = request.getRequestDispatcher("JoinForm.jsp");
        rd.forward(request, response);
        return;
    }

    String email = request.getParameter("email");

    String job = request.getParameter("job");

    String idValSql = "select count(*) from member where id = ?";

    try{
        Context init = new InitialContext();
        DataSource ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");
        conn = ds.getConnection();
        pstmt = conn.prepareStatement(idValSql);

        pstmt.setString(1,id);

        rs = pstmt.executeQuery();
        if (rs.next() && rs.getInt(1) > 0) {
            request.setAttribute("error", "이미 사용 중인 아이디입니다.");
            RequestDispatcher rd = request.getRequestDispatcher("JoinForm.jsp");
            rd.forward(request, response);
            return;
        }

        pstmt.close();
        rs = null;

        String insertSql = "insert into member(id,password,name,email,job) values (?,?,?,?,?) ";
        pstmt = conn.prepareStatement(insertSql);

        pstmt.setString(1,id);
        pstmt.setString(2,password);
        pstmt.setString(3,name);
        pstmt.setString(4,email);
        pstmt.setString(5,job);

        int rsU = pstmt.executeUpdate();
        if(rsU > 0){
            Pout.println("<script>");
            Pout.println("alert('회원가입이 완료되었습니다.');");
            Pout.println("location.href = 'loginForm.jsp';");
            Pout.println("</script>");
            Pout.flush();
        }else{
            Pout.println("<script>");
            Pout.println("alert('회원가입에 실패했습니다.');");
            Pout.println("history.back();");
            Pout.println("</script>");
            Pout.flush();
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
    <title>Title</title>
</head>
<body>
</body>
</html>
