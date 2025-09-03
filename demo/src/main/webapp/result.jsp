<%--
  Created by IntelliJ IDEA.
  User: JDW
  Date: 2025-08-27
  Time: 오후 1:39
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>result</title>

</head>
<%
    response.setContentType("calcurator/html");
    request.setCharacterEncoding("euc-kr");
    String name = request.getParameter("name");
    String job = request.getParameter("job");
    String hobby[] = request.getParameterValues("hobby");
    double result = 0;

    double x = Double.parseDouble(Rx);
    double y = Double.parseDouble(Ry);

    if(op.equals("+")){
        result = x + y;
    }else if(op.equals("-")){
        result = x - y;
    }else if(op.equals("*")){
        result = x * y;
    } else if(op.equals("/")){
        result = x / y;
    }

    request.setAttribute("result", result);
    request.setAttribute("num1", Rx);
    request.setAttribute("num2", Ry);
    request.setAttribute("operator", op);


%>
<body>
<%
    Cookie cookie[] = request.getCookies();
%>
<%= cookie[0].getName()%> 에 설정된 쿠키값: <%= cookie[0].getValue() %>
4. 프로토콜${request.getProtocol()}
</br>

</body>
</html>
