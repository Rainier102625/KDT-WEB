//
// Source code recreated from a .class file by IntelliJ IDEA
// (powered by FernFlower decompiler)
//

package net.board.db;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.naming.Context;
import javax.naming.InitialContext;
import javax.sql.DataSource;

public class BoardDAO {
    Connection con;
    PreparedStatement pstmt;
    ResultSet rs;
    DataSource ds;

    public BoardDAO() {
        try {
            Context init = new InitialContext();
            this.ds = (DataSource)init.lookup("java:comp/env/jdbc/MySQLDB");
        } catch (Exception ex) {
            System.out.println("DB 실패 : " + String.valueOf(ex));
        }
    }

    public int getListCount() {
        int x = 0;

        try {
            this.con = this.ds.getConnection();
            this.pstmt = this.con.prepareStatement("select count(*) from board");
            this.rs = this.pstmt.executeQuery();
            if (this.rs.next()) {
                x = this.rs.getInt(1);
            }
        } catch (Exception ex) {
            System.out.println("getListCount 실패: " + String.valueOf(ex));
        } finally {
            if (this.rs != null) {
                try {
                    this.rs.close();
                } catch (SQLException var18) {
                }
            }

            if (this.pstmt != null) {
                try {
                    this.pstmt.close();
                } catch (SQLException var17) {
                }
            }

            if (this.con != null) {
                try {
                    this.con.close();
                } catch (SQLException var16) {
                }
            }
        }
        return x;
    }

    public List getBoardList(int page, int limit) {
        String board_list_sql = "select * from (select row_number() over() rnum,BOARD_NUM,BOARD_NAME,BOARD_SUBJECT,BOARD_CONTENT,BOARD_FILE,BOARD_RE_REF,BOARD_RE_LEV,BOARD_RE_SEQ,BOARD_READCOUNT,BOARD_DATE from (select * from board order by BOARD_RE_REF desc,BOARD_RE_SEQ asc) AS s)AS u where rnum>=? and rnum<=?";
        List list = new ArrayList();
        int startrow = (page - 1) * 10 + 1;
        int endrow = startrow + limit - 1;

        try {
            this.con = this.ds.getConnection();
            this.pstmt = this.con.prepareStatement(board_list_sql);
            this.pstmt.setInt(1, startrow);
            this.pstmt.setInt(2, endrow);
            this.rs = this.pstmt.executeQuery();

            while(this.rs.next()) {
                BoardBean board = new BoardBean();
                board.setBOARD_NUM(this.rs.getInt("BOARD_NUM"));
                board.setBOARD_NAME(this.rs.getString("BOARD_NAME"));
                board.setBOARD_SUBJECT(this.rs.getString("BOARD_SUBJECT"));
                board.setBOARD_CONTENT(this.rs.getString("BOARD_CONTENT"));
                board.setBOARD_FILE(this.rs.getString("BOARD_FILE"));
                board.setBOARD_RE_REF(this.rs.getInt("BOARD_RE_REF"));
                board.setBOARD_RE_LEV(this.rs.getInt("BOARD_RE_LEV"));
                board.setBOARD_RE_SEQ(this.rs.getInt("BOARD_RE_SEQ"));
                board.setBOARD_READCOUNT(this.rs.getInt("BOARD_READCOUNT"));
                board.setBOARD_DATE(this.rs.getDate("BOARD_DATE"));
                list.add(board);
            }
        } catch (Exception ex) {
            System.out.println("getBoardList 실패 : " + String.valueOf(ex));
        } finally {
            if (this.rs != null) {
                try {
                    this.rs.close();
                } catch (SQLException var23) {
                }
            }

            if (this.pstmt != null) {
                try {
                    this.pstmt.close();
                } catch (SQLException var22) {
                }
            }

            if (this.con != null) {
                try {
                    this.con.close();
                } catch (SQLException var21) {
                }
            }

        }

        return list;
    }

    public boolean boardInsert(BoardBean board) {
        int num = 0;
        String sql = "";
        int result = 0;

        try {
            this.con = this.ds.getConnection();
            this.pstmt = this.con.prepareStatement("select max(board_num) from board");
            this.rs = this.pstmt.executeQuery();
            if (this.rs.next()) {
                num = this.rs.getInt(1) + 1;
            } else {
                num = 1;
            }

            sql = "insert into board (BOARD_NUM,BOARD_NAME,BOARD_PASS,BOARD_SUBJECT,";
            sql = sql + "BOARD_CONTENT, BOARD_FILE, BOARD_RE_REF,BOARD_RE_LEV,BOARD_RE_SEQ,BOARD_READCOUNT,BOARD_DATE) values(?,?,?,?,?,?,?,?,?,?,now())";
            this.pstmt = this.con.prepareStatement(sql);
            this.pstmt.setInt(1, num);
            this.pstmt.setString(2, board.getBOARD_NAME());
            this.pstmt.setString(3, board.getBOARD_PASS());
            this.pstmt.setString(4, board.getBOARD_SUBJECT());
            this.pstmt.setString(5, board.getBOARD_CONTENT());
            this.pstmt.setString(6, board.getBOARD_FILE());
            this.pstmt.setInt(7, num);
            this.pstmt.setInt(8, 0);
            this.pstmt.setInt(9, 0);
            this.pstmt.setInt(10, 0);
            result = this.pstmt.executeUpdate();
        } catch (Exception ex) {
            System.out.println("boardInsert 실패 : " + String.valueOf(ex));
        } finally {
            if (this.rs != null) {
                try {
                    this.rs.close();
                } catch (SQLException var21) {
                }
            }

            if (this.pstmt != null) {
                try {
                    this.pstmt.close();
                } catch (SQLException var20) {
                }
            }

            if (this.con != null) {
                try {
                    this.con.close();
                } catch (SQLException var19) {
                }
            }

        }

        return result != 0;
    }

    public boolean boardModify(BoardBean modifyboard) throws Exception {
        String sql = "update board set BOARD_SUBJECT=?,BOARD_CONTENT=? where BOARD_NUM=?";
        int result = 0;

        try {
            this.con = this.ds.getConnection();
            this.pstmt = this.con.prepareStatement(sql);
            this.pstmt.setString(1, modifyboard.getBOARD_SUBJECT());
            this.pstmt.setString(2, modifyboard.getBOARD_CONTENT());
            this.pstmt.setInt(3, modifyboard.getBOARD_NUM());
            result = this.pstmt.executeUpdate();
        } catch (Exception ex) {
            System.out.println("boardModify 실패 : " + String.valueOf(ex));
        } finally {
            if (this.rs != null) {
                try {
                    this.rs.close();
                } catch (SQLException var20) {
                }
            }

            if (this.pstmt != null) {
                try {
                    this.pstmt.close();
                } catch (SQLException var19) {
                }
            }

            if (this.con != null) {
                try {
                    this.con.close();
                } catch (SQLException var18) {
                }
            }

        }

        return result != 0;
    }

    public boolean isBoardWriter(int num, String pass) {
        String board_sql = "select * from board where BOARD_NUM=?";
        int result = 0;

        try {
            this.con = this.ds.getConnection();
            this.pstmt = this.con.prepareStatement(board_sql);
            this.pstmt.setInt(1, num);
            this.rs = this.pstmt.executeQuery();
            this.rs.next();
            if (pass.equals(this.rs.getString("BOARD_PASS"))) {
                result = 1;
            }
        } catch (SQLException ex) {
            System.out.println("isBoardWriter 실패 : " + String.valueOf(ex));
        } finally {
            if (this.rs != null) {
                try {
                    this.rs.close();
                } catch (SQLException var21) {
                }
            }

            if (this.pstmt != null) {
                try {
                    this.pstmt.close();
                } catch (SQLException var20) {
                }
            }

            if (this.con != null) {
                try {
                    this.con.close();
                } catch (SQLException var19) {
                }
            }

        }

        return result != 0;
    }

    public boolean boardDelete(int num) {
        String board_delete_sql = "delete from board where BOARD_num=?";
        int result = 0;

        try {
            this.con = this.ds.getConnection();
            this.pstmt = this.con.prepareStatement(board_delete_sql);
            this.pstmt.setInt(1, num);
            result = this.pstmt.executeUpdate();
            if (result != 0) {
                return true;
            }
        } catch (Exception ex) {
            System.out.println("boardDelete 실패 : " + String.valueOf(ex));
            return false;
        } finally {
            if (this.rs != null) {
                try {
                    this.rs.close();
                } catch (SQLException var23) {
                }
            }

            if (this.pstmt != null) {
                try {
                    this.pstmt.close();
                } catch (SQLException var22) {
                }
            }

            if (this.con != null) {
                try {
                    this.con.close();
                } catch (SQLException var21) {
                }
            }
        }
        return false;
    }

    public void setReadCountUpdate(int num) throws Exception {
        String sql = "update board set BOARD_READCOUNT = BOARD_READCOUNT+1 where BOARD_NUM = " + num;

        try {
            this.con = this.ds.getConnection();
            this.pstmt = this.con.prepareStatement(sql);
            this.pstmt.executeUpdate();
        } catch (SQLException ex) {
            System.out.println("setReadCountUpdate 실패 : " + String.valueOf(ex));
        } finally {
            if (this.rs != null) {
                try {
                    this.rs.close();
                } catch (SQLException var19) {
                }
            }

            if (this.pstmt != null) {
                try {
                    this.pstmt.close();
                } catch (SQLException var18) {
                }
            }

            if (this.con != null) {
                try {
                    this.con.close();
                } catch (SQLException var17) {
                }
            }

        }

    }

    public BoardBean getDetail(int num) throws Exception {
        BoardBean board = null;

        try {
            this.con = this.ds.getConnection();
            this.pstmt = this.con.prepareStatement("select * from board where BOARD_NUM = ?");
            this.pstmt.setInt(1, num);
            this.rs = this.pstmt.executeQuery();
            if (this.rs.next()) {
                board = new BoardBean();
                board.setBOARD_NUM(this.rs.getInt("BOARD_NUM"));
                board.setBOARD_NAME(this.rs.getString("BOARD_NAME"));
                board.setBOARD_SUBJECT(this.rs.getString("BOARD_SUBJECT"));
                board.setBOARD_CONTENT(this.rs.getString("BOARD_CONTENT"));
                board.setBOARD_FILE(this.rs.getString("BOARD_FILE"));
                board.setBOARD_RE_REF(this.rs.getInt("BOARD_RE_REF"));
                board.setBOARD_RE_LEV(this.rs.getInt("BOARD_RE_LEV"));
                board.setBOARD_RE_SEQ(this.rs.getInt("BOARD_RE_SEQ"));
                board.setBOARD_READCOUNT(this.rs.getInt("BOARD_READCOUNT"));
                board.setBOARD_DATE(this.rs.getDate("BOARD_DATE"));
            }

            BoardBean var5 = board;
            return var5;
        } catch (Exception ex) {
            System.out.println("getDetail 실패 : " + String.valueOf(ex));
        } finally {
            if (this.rs != null) {
                try {
                    this.rs.close();
                } catch (SQLException var20) {
                }
            }

            if (this.pstmt != null) {
                try {
                    this.pstmt.close();
                } catch (SQLException var19) {
                }
            }

            if (this.con != null) {
                try {
                    this.con.close();
                } catch (SQLException var18) {
                }
            }

        }

        return null;
    }

    public int boardReply(BoardBean board) {
        String board_max_sql = "select MAX(board_num) from board";
        String sql = "";
        int num = 0;
        int result = 0;
        int re_ref = board.getBOARD_RE_REF();
        int re_lev = board.getBOARD_RE_LEV();
        int re_seq = board.getBOARD_RE_SEQ();

        try {
            this.con = this.ds.getConnection();
            this.pstmt = this.con.prepareStatement(board_max_sql);
            this.rs = this.pstmt.executeQuery();
            if (this.rs.next()) {
                num = this.rs.getInt(1) + 1;
            } else {
                num = 1;
            }

            sql = "update board set BOARD_RE_SEQ=BOARD_RE_SEQ+1 where BOARD_RE_REF=? ";
            sql = sql + "and BOARD_RE_SEQ>?";
            this.pstmt = this.con.prepareStatement(sql);
            this.pstmt.setInt(1, re_ref);
            this.pstmt.setInt(2, re_seq);
            result = this.pstmt.executeUpdate();
            ++re_seq;
            ++re_lev;
            sql = "insert into board (BOARD_NUM,BOARD_NAME,BOARD_PASS,BOARD_SUBJECT,";
            sql = sql + "BOARD_CONTENT, BOARD_FILE,BOARD_RE_REF,BOARD_RE_LEV,BOARD_RE_SEQ,";
            sql = sql + "BOARD_READCOUNT,BOARD_DATE) values(?,?,?,?,?,?,?,?,?,?,sysdate())";
            this.pstmt = this.con.prepareStatement(sql);
            this.pstmt.setInt(1, num);
            this.pstmt.setString(2, board.getBOARD_NAME());
            this.pstmt.setString(3, board.getBOARD_PASS());
            this.pstmt.setString(4, board.getBOARD_SUBJECT());
            this.pstmt.setString(5, board.getBOARD_CONTENT());
            this.pstmt.setString(6, "");
            this.pstmt.setInt(7, re_ref);
            this.pstmt.setInt(8, re_lev);
            this.pstmt.setInt(9, re_seq);
            this.pstmt.setInt(10, 0);
            this.pstmt.executeUpdate();
            int var11 = num;
            return var11;
        } catch (SQLException ex) {
            System.out.println("boardReply 실패 : " + String.valueOf(ex));
        } finally {
            if (this.rs != null) {
                try {
                    this.rs.close();
                } catch (SQLException var26) {
                }
            }

            if (this.pstmt != null) {
                try {
                    this.pstmt.close();
                } catch (SQLException var25) {
                }
            }

            if (this.con != null) {
                try {
                    this.con.close();
                } catch (SQLException var24) {
                }
            }
        }
        return 0;
    }
}
