package com.example.jdbc_jsp;

import java.sql.*;
import java.util.*;

public class dbcp {
    private Vector connections = new Vector(10);
    private String _driver = "com.mysql.jdbc.Driver";
    private String _url = "jdbc:mysql://localhost:3306/";
    private String _user = "root";
    private String _password = "";
    private boolean _traceOn = false;
    private boolean initialized = false;
    private int _openConnections = 10;
    private static dbcp instance = null;

    public dbcp(){

    }

}
