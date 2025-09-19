<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-03
  Time: 오후 9:21
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import ="java.io.*" %>
<html>
<head>
</head>
<%
    request.setCharacterEncoding("UTF-8");

    String uploadPath = application.getRealPath("/upload");
    File dir = new File(uploadPath);
    File[] files = dir.listFiles();
%>
<body>
<h1>다운로드 폴더 목록</h1>
<% if(files.length == 0){%>
<p>파일이 없습니다.</p>
<%
} else{
    for (File f: files){
        String fname = f.getName();
        String link = "/upload/"+ fname;
%>
<a href = "<%= link %>" download="<%=fname%>"><%=fname%></a>
<br>
<%
    }
}
%>
</body>
</html>
