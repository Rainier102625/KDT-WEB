package com.example.calculatorjsp;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.*;


@WebServlet("/calculator")
public class Calculator extends HttpServlet {
  public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    response.setContentType("calcurator/html");
    request.setCharacterEncoding("euc-kr");
    String Rx = request.getParameter("x");
    String Ry = request.getParameter("y");
    String op = request.getParameter("operation");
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

    RequestDispatcher dispatcher = request.getRequestDispatcher("/src/main/webapp/CalculatorResult.jsp");
//    try {
//      // 예외가 발생할 수 있는 코드
//      dispatcher.forward(request, response);
//    } catch (ServletException e) {
//      // 예외가 발생했을 때 실행할 코드
//      e.printStackTrace(); // 보통 에러 로그를 남깁니다.
//    }
    dispatcher.forward(request, response);
  }
}
