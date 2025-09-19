//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by FernFlower decompiler)
//

package net.board.action;

import java.io.PrintWriter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import net.board.db.BoardBean;
import net.board.db.BoardDAO;

public class BoardModifyAction implements Action {
    public ActionForward execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
        request.setCharacterEncoding("euc-kr");
        ActionForward forward = new ActionForward();
        boolean result = false;
        int num = Integer.parseInt(request.getParameter("BOARD_NUM"));
        BoardDAO boarddao = new BoardDAO();
        BoardBean boarddata = new BoardBean();
        boolean usercheck = boarddao.isBoardWriter(num, request.getParameter("BOARD_PASS"));
        if (!usercheck) {
            response.setContentType("text/html;charset=euc-kr");
            PrintWriter out = response.getWriter();
            out.println("<script>");
            out.println("alert('������ ������ �����ϴ�.');");
            out.println("history.back();");
            out.println("</script>");
            out.close();
            return null;
        } else {
            try {
                boarddata.setBOARD_NUM(num);
                boarddata.setBOARD_SUBJECT(request.getParameter("BOARD_SUBJECT"));
                boarddata.setBOARD_CONTENT(request.getParameter("BOARD_CONTENT"));
                result = boarddao.boardModify(boarddata);
                if (!result) {
                    System.out.println("�Խ��� ���� ����");
                    return null;
                } else {
                    System.out.println("�Խ��� ���� �Ϸ�");
                    forward.setRedirect(true);
                    forward.setPath("./BoardDetailAction.bo?num=" + boarddata.getBOARD_NUM());
                    return forward;
                }
            } catch (Exception ex) {
                ex.printStackTrace();
                return null;
            }
        }
    }
}
