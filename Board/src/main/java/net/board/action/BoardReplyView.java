//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by FernFlower decompiler)
//

package net.board.action;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import net.board.db.BoardBean;
import net.board.db.BoardDAO;

public class BoardReplyView implements Action {
    public ActionForward execute(HttpServletRequest request, HttpServletResponse response) throws Exception {
        ActionForward forward = new ActionForward();
        BoardDAO boarddao = new BoardDAO();
        new BoardBean();
        int num = Integer.parseInt(request.getParameter("num"));
        BoardBean boarddata = boarddao.getDetail(num);
        if (boarddata == null) {
            System.out.println("���� ������ �̵� ����");
            return null;
        } else {
            System.out.println("���� ������ �̵� �Ϸ�");
            request.setAttribute("boarddata", boarddata);
            forward.setRedirect(false);
            forward.setPath("./board/qna_board_reply.jsp");
            return forward;
        }
    }
}
