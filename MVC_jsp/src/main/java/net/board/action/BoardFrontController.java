package net.board.action;

import javax.servlet.RequestDispatcher;
import javax.servlet.Servlet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Objects;

public class BoardFrontController extends HttpServlet implements Servlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doProcess(request, response);
    }
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doProcess(request, response);
    }

    public void doProcess (HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String RequestURI = request.getRequestURI();
        String ContextPath = request.getContextPath();
        String command =  RequestURI.substring(ContextPath.length());

        ActionForward forward = null;
        Action action = null;

        if(command.equals("/BoardWrite.bo")) {
            forward = new ActionForward();
            forward.setRedirect(false);
            forward.setPath("./board/qna_board_write.jsp");
        }else if(command.equals("/BoardList.bo")){
            action = new BoardListAction();
            try{
                forward = action.execute(request, response);
            }catch(Exception e){
                e.printStackTrace();
            }
        }else if(command.equals("/BoardAddAction.bo")){

        }

        if(forward.isRedirect()){
            response.sendRedirect(forward.getPath());
        }else{
            RequestDispatcher dispatcher = request.getRequestDispatcher(forward.getPath());
            dispatcher.forward(request, response);
        }
    }
}
