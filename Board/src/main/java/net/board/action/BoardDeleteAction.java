//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by FernFlower decompiler)
//

package net.board.action;

import java.io.PrintWriter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import net.board.db.BoardDAO;

public class BoardDeleteAction implements Action {
    public ActionForward execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
        ActionForward forward = new ActionForward();
        request.setCharacterEncoding("euc-kr");
        boolean result = false;
        boolean usercheck = false;
        int num = Integer.parseInt(request.getParameter("num"));
        BoardDAO boarddao = new BoardDAO();
        usercheck = boarddao.isBoardWriter(num, request.getParameter("BOARD_PASS"));
        if (!usercheck) {
            response.setContentType("text/html;charset=euc-kr");
            PrintWriter out = response.getWriter();
            out.println("<script>");
            out.println("alert('������ ������ �����ϴ�.');");
            out.println("location.href='./BoardList.bo';");
            out.println("</script>");
            out.close();
            return null;
        } else {
            result = boarddao.boardDelete(num);
            if (!result) {
                System.out.println("�Խ��� ���� ����");
                return null;
            } else {
                System.out.println("�Խ��� ���� ����");
                forward.setRedirect(true);
                forward.setPath("./BoardList.bo");
                return forward;
            }
        }
    }
}
