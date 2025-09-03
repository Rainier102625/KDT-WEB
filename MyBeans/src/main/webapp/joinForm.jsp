<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" language="java"%>
<!DOCTYPE html>
<html>
<head>
  <title>JSP - Hello World</title>
  <meta charset="UTF-8">
</head>
<body>
<h1>MyBeans</h1>

<br/>

<form id = "signupForm" method="post" action="joinChk.jsp">
  <table border="1" align="center" cellspacing="0">
    <tr align="center">
      <td colspan="2" align="center">회원 기본 정보</td>
    </tr>
    <tr>
      <td>아이디:</td>
      <td>
        <input class = "input-generally" type="text" id = "ID" name = "id" placeholder="6~12자의 영문 소문자와 숫자로만 입력">
        <br>
        <span id="ValidationID"></span>
      </td>
    </tr>
    <tr>
      <td>비밀번호:</td>
      <td>
        <input class = "input-generally" type="password" id = "PW" name = "pw" placeholder="8자 이상 영문 대소문자와 숫자로만 입력">
        <br>
        <span id="ValidationPW"></span>
      </td>
    </tr>
    <tr>
      <td>비밀번호확인:</td>
      <td>
        <input class = "input-generally" type="password" id="PWCheck" name = "pwC">
        <br>
        <span id="ValidationPWCheck"></span></td>
    </tr>
    <tr>
      <td colspan="2" align="center"> 개인 신상 정보</td>
    </tr>
    <tr>
      <td>이름:</td>
      <td>
        <input type="text" id = "name" name = "name">
        <br>
        <span id="NameCheck"></span>
      </td>
    </tr>
    <tr>
      <td>이메일주소:</td>
      <td ><input type="text" id = "EmailId" name = "email" >@<input type="text" id="EmailDomain" placeholder="직접입력">
        <br>
        <span id = "emailCheck"></span>
      </td>
    </tr>
    <tr>
      <td>주민등록번호:</td>
      <td><input type="text" id="RSFNumber" maxlength="6" name = "RSFNumber"> - <input type="password" id="RSSNumber" maxlength="7" name = "RSSNumber"> 예) 123456-1234567
        <br>
        <span id="RSNCheck"></span>
      </td>
    </tr>
    <tr>
      <td>생일:</td>
      <td><input class = "input-birth" type="text" id = "birthYear" readonly>년
        <input class = "input-birth" type="text" id = "birthMonth" readonly>월
        <input class = "input-birth" type="text" id = "birthDay" readonly>일
      </td>
    </tr>
    <tr>
      <td>거주지:</td>
      <td>
        <input type="text" id="postcode" placeholder="우편번호" name = "postcode" readonly>
        <button type = "button" onclick="searchPost()">주소 검색</button>
        <br>
        <input type ="text" id="address" placeholder="주소" style="width:80%" readonly>
        <br>
        <input type = "text" id="detailAddress" placeholder="상세 주소" style="width:60%">
        <br>
        <span id = "postCheck"></span>
      </td>
    </tr>
    <tr>
      <td>관심분야:</td>
      <td>
        <input type="checkbox" name="hobby" value="컴퓨터">컴퓨터
        <input type="checkbox" name="hobby" value="인터넷">인터넷
        <input type="checkbox" name="hobby" value="여행">여행
        <input type="checkbox" name="hobby" value="영화감상">영화감상
        <input type="checkbox" name="hobby" value="음악감상">음악감상
        <br>
        <span id = "hobbyCheck"></span>
      </td>
    </tr>
    <tr>
      <td>자기소개:</td>
      <td><textarea class = "textarea-generally" id = "textareaMine" cols = "30" rows="10" name = "textareaMine"></textarea>
        <br>
        <span id = "textareaCheck"></span>
      </td>
    </tr>
  </table>
  <p align="center">
    <button type="submit" value="회원 가입">회원 가입</button>
    <button type="reset" value="다시 입력" class="erase">다시 입력</button>
  </p>
  <script src = "SignUpJs.js"></script>
  <script src = "//t1.daumcdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
</form>
</body>
</html>