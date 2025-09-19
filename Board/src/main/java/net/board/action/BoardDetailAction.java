//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by FernFlower decompiler)
//

package net.board.action;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import net.board.db.BoardBean;
import net.board.db.BoardDAO;

public class BoardDetailAction implements Action {
    public ActionForward execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
        request.setCharacterEncoding("euc-kr");
        BoardDAO boarddao = new BoardDAO();
        new BoardBean();
        int num = Integer.parseInt(request.getParameter("num"));
        boarddao.setReadCountUpdate(num);
        BoardBean boarddata = boarddao.getDetail(num);
        if (boarddata == null) {
            System.out.println("�\udbb3\udf3a��� ����");
            return null;
        } else {
            System.out.println("�\udbb3\udf3a��� ����");
            request.setAttribute("boarddata", boarddata);
            ActionForward forward = new ActionForward();
            forward.setRedirect(false);
            forward.setPath("./board/qna_board_view.jsp");
            return forward;
        }
    }
}
