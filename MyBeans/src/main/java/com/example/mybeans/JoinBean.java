package com.example.mybeans;

public class JoinBean {

    private String id;
    private String pw;
    private String pwC;
    private String name;
    private String email;
    private String RSFNumber;
    private String RSSNumber;
    private String hobby[];

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getPw() {
        return pw;
    }

    public void setPw(String pw) {
        this.pw = pw;
    }

    public String getPwC() {
        return pwC;
    }

    public void setPwC(String pwC) {
        this.pwC = pwC;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getRSFNumber() {
        return RSFNumber;
    }

    public void setRSFNumber(String RSFNumber) {
        this.RSFNumber = RSFNumber;
    }

    public String getRSSNumber() {
        return RSSNumber;
    }

    public void setRSSNumber(String RSSNumber) {
        this.RSSNumber = RSSNumber;
    }

    public String[] getHobby() {
        return hobby;
    }

    public void setHobby(String[] hobby) {
        this.hobby = hobby;
    }

    public String getTextareaMine() {
        return textareaMine;
    }

    public void setTextareaMine(String textareaMine) {
        this.textareaMine = textareaMine;
    }

    private String textareaMine;

    public String getPostcode() {
        return postcode;
    }

    public void setPostcode(String postcode) {
        this.postcode = postcode;
    }

    private String postcode;

    public JoinBean() {}

    public JoinBean(String id, String pw, String pwC, String name, String email, String RSFNumber, String RSSNumber, String[] hobby, String textareaMine, String postcode) {
        this.id = id;
        this.pw = pw;
        this.pwC = pwC;
        this.name = name;
        this.email = email;
        this.RSFNumber = RSFNumber;
        this.RSSNumber = RSSNumber;
        this.hobby = hobby;
        this.textareaMine = textareaMine;
        this.postcode = postcode;
    }
}
