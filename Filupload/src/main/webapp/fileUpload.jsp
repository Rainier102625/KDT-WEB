<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-09-03
  Time: 오후 5:39
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<%@ page import ="com.oreilly.servlet.MultipartRequest" %>
<%@ page import ="com.oreilly.servlet.multipart.DefaultFileRenamePolicy" %>
<%@ page import ="java.util.*" %>

<%
    String uploadPath = request.getRealPath("/upload");
    System.out.println("실제 파일 업로드 경로: " + uploadPath);
    int size = 10 * 1024 * 1024;
    String author = "";
    String subject = "";
    String filename1 = "";
    String filename2 = "";

    try{
        MultipartRequest multi = new MultipartRequest(request, uploadPath,
                size,"UTF-8",new DefaultFileRenamePolicy());
        author = multi.getParameter("author");
        subject = multi.getParameter("subject");

        Enumeration files = multi.getFileNames();

        String file1 =(String)files.nextElement();
        filename1 = multi.getFilesystemName(file1);
        String file2 = (String)files.nextElement();
        filename2 = multi.getFilesystemName(file2);
    }catch (Exception e){
        e.printStackTrace();
    }

%>
<body>
<form name = "fileCheck" action = "fileCheck.jsp" method="post">
    <input type = "hidden" name = "author" value="<%=author%>">
    <input type = "hidden" name = "subject" value="<%=subject%>">
    <input type = "hidden" name = "filename1" value="<%=filename1%>">
    <input type = "hidden" name = "filename2" value="<%=filename2%>">
</form>
<a href="#" onclick="javascript:document.fileCheck.submit()">업로드 페이지 이동</a>
<a href="#" onclick="javascript:document.fileCheck.submit()">다운로드 페이지 이동</a>
</body>
</html>
