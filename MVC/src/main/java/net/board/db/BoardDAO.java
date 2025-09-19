package net.board.db;

import javax.naming.Context;
import javax.naming.InitialContext;
import javax.sql.DataSource;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.*;

public class BoardDAO {
    Connection con = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;

    DataSource ds = null;

    public BoardDAO() {
        try{
            Context init = new InitialContext();
            ds = (DataSource) init.lookup("java:comp/env/jdbc/MySQLDB");

//            conn = ds.getConnection();

        }catch(Exception e){
            System.out.println("DB 실패 : "+ e);
            return;
        }
    }
    public List getBoardList(int page, int limit) {
        String board_list_sql = "select * from "
                + "(select row_number() over() rnum,BOARD_NUM,BOARD_NAME,BOARD_SUBJECT,"
                + "BOARD_CONTENT,BOARD_FILE,BOARD_RE_REF,BOARD_RE_LEV,"
                + "BOARD_RE_SEQ,BOARD_READCOUNT,BOARD_DATE from "
                + "(select * from board order by BOARD_RE_REF desc,BOARD_RE_SEQ asc) AS s)AS u "
                + "where rnum>=? and rnum<=?";

        List list = new ArrayList();

        int startrow = (page - 1) * 10 + 1;
        int endrow = startrow + limit - 1;
        try {

            con = ds.getConnection();

            pstmt = con.prepareStatement(board_list_sql);
            pstmt.setInt(1, startrow);
            pstmt.setInt(2, endrow);
            rs = pstmt.executeQuery();

            while (rs.next()) {
                BoardBean board = new BoardBean();
                board.setBOARD_NUM(rs.getInt("BOARD_NUM"));
                board.setBOARD_NAME(rs.getString("BOARD_NAME"));
                board.setBOARD_SUBJECT(rs.getString("BOARD_SUBJECT"));
                board.setBOARD_CONTENT(rs.getString("BOARD_CONTENT"));
                board.setBOARD_FILE(rs.getString("BOARD_FILE"));
                board.setBOARD_RE_REF(rs.getInt("BOARD_RE_REF"));
                board.setBOARD_RE_LEV(rs.getInt("BOARD_RE_LEV"));
                board.setBOARD_RE_SEQ(rs.getInt("BOARD_RE_SEQ"));
                board.setBOARD_READCOUNT(rs.getInt("BOARD_READCOUNT"));
                board.setBOARD_DATE(rs.getDate("BOARD_DATE"));
                list.add(board);
            }

        } catch (Exception ex) {
            System.out.println("getBoardList 실패 : " + ex);
        } finally {
            if (rs != null)
                try {
                    rs.close();
                } catch (SQLException ex) {
                }
            if (pstmt != null)
                try {
                    pstmt.close();
                } catch (SQLException ex) {
                }
            if(con != null)
                try {
                    con.close();
                } catch(SQLException ex) {

                }
        }
        return list;
    }

    public int getListCount() {
        int x= 0;
        try {
            con = ds.getConnection();
            pstmt = con.prepareStatement("select count(*) from board");
            rs = pstmt.executeQuery();

            if(rs.next()) {
                x=rs.getInt(1);
            }
        }catch (Exception ex) {
            System.out.println("getListCount 실패"+ex);
        } finally {
            if(rs != null)
                try { rs.close();
                }catch(SQLException ex) {}
            if(pstmt != null)
                try { pstmt.close();
                } catch(SQLException ex) {}
            if(con != null)
                try { con.close();
                }catch (SQLException ex) {}
        }
        return 0;
    }

}
