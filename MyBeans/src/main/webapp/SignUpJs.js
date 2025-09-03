const ID = document.getElementById("ID");
const valID = document.getElementById("ValidationID");

const PW= document.getElementById("PW");
const valPW = document.getElementById("ValidationPW");
const PWCheck= document.getElementById("PWCheck");
const valPWCheck = document.getElementById("ValidationPWCheck");

const name = document.getElementById("name");
const nameCheck = document.getElementById("NameCheck");

const EmailId = document.getElementById("EmailId");
const EmailDomain = document.getElementById("EmailDomain");
const emailCheck = document.getElementById("emailCheck");

const RSFNumber = document.getElementById("RSFNumber");
const RSSNumber = document.getElementById("RSSNumber");
const RSNCheck = document.getElementById("RSNCheck");

const birthYear = document.getElementById("birthYear");
const birthMonth = document.getElementById("birthMonth");
const birthDay = document.getElementById("birthDay");

const hobby = document.querySelectorAll("input[type='checkbox']");
const hobbyCheck= document.getElementById("hobbyCheck");

const textareaMine = document.getElementById("textareaMine");
const textareaCheck = document.getElementById("textareaCheck");

const postcode = document.getElementById("postcode");
const detailAddress = document.getElementById("detailAddress");
const postCheck = document.getElementById("postCheck");

const signupForm = document.getElementById("signupForm");

let IdV;
let PwV ;
let PwCV;
let NameV;
let EmailIdV;
let EmailDomainV;
let RSFNumberV;
let RSSNumberV;
let HobbyV;
let textareaV;




ID.addEventListener("keyup", () => {
  const idValue = ID.value;
  const Chars = "abcdefghijklmnopqrstuvwxyz0123456789"
  let isValid = true;

  // 길이 검사
  if (idValue.length < 6 || idValue.length > 12) {
    valID.textContent = '아이디는 6자 이상 12자 이하여야 합니다.';
    valID.className = 'error';
    return;
  }

  // 문자 종류 검사
  for (let i = 0; i < idValue.length; i++) {
    // 허용된 문자 목록에 현재 글자가 포함되어 있는지 확인
    if (!Chars.includes(idValue[i])) {
      isValid = false;
      break; // 유효하지 않은 문자가 발견되면 즉시 중단
    }
  }

  if (isValid) {
    valID.textContent = '사용 가능한 아이디입니다.';
    valID.className = 'success';
    IdV = 1;
  } else {
    valID.textContent = '아이디는 영문 소문자와 숫자만 사용할 수 있습니다.';
    valID.className = 'error';
    IdV = 0;
  }
})

PW.addEventListener('keyup', function() {
  const pwValue = PW.value;

  // 조건 충족 여부를 확인할 깃발(flag) 변수
  let hasLetter = false;
  let hasNumber = false;

  // 1. 길이 검사
  if (pwValue.length < 8) {
    valPW.textContent = '비밀번호는 8자 이상이어야 합니다.';
    valPW.className = 'error';
    return;
  }

  // 2. 문자 조합 검사 (for 반복문)
  for (let i = 0; i < pwValue.length; i++) {
    const char = pwValue[i];
    // isNaN(char) -> char가 숫자가 아니면 true
    if (isNaN(char)) {
      hasLetter = true;
    } else {
      hasNumber = true;
    }
  }

  if (hasLetter && hasNumber) {
    valPW.textContent = '안전한 비밀번호입니다.';
    valPW.className = 'success';
    PwV = 1;
  } else {
    valPW.textContent = '비밀번호는 영문 대소문자, 숫자를 모두 포함해야 합니다.';
    valPW.className = 'error';
    PwV = 0;
  }

  PWCheck.addEventListener('keyup', function() {
    if (PW.value === PWCheck.value) {
      valPWCheck.textContent = '비밀번호가 일치합니다.';
      valPWCheck.className = 'success';
      PwCV = 1;
    } else {
      valPWCheck.textContent = '비밀번호가 일치하지 않습니다.';
      valPWCheck.className = 'error';
      PwCV = 0;
    }
  });


  name.addEventListener("keyup", () => {
    if (name.value.length == 0) {
      nameCheck.textContent = "이름을 입력하세요";
      nameCheck.className = 'error';
      NameV = 0
    }else {
      nameCheck.textContent = "";
      NameV = 1;
    }
  });
});

  const validationEmail = () =>{
    const idPart = EmailId.value;
    const domainPart = EmailDomain.value;

    // 아이디 부분 검사
    const isIdValid = idPart.length > 0 && !idPart.includes('@') && !idPart.includes(' ');

    // 도메인 부분 검사
    const lastDotIndex = domainPart.lastIndexOf('.');
    const isDomainValid =
      domainPart.length > 0 &&
      !domainPart.includes('@') &&
      !domainPart.includes(' ') &&
      lastDotIndex > 0 && // '.'이 있고, 맨 앞이 아님
      domainPart.length > lastDotIndex + 2; // 마지막 '.' 뒤에 최소 두 글자 이상

    // 최종 결과 판정
    if (isIdValid && isDomainValid) {
      emailCheck.textContent = '유효한 이메일 형식입니다.';
      emailCheck.className = 'success';
      EmailIdV = 1;
      EmailDomainV = 1;
    } else {
      emailCheck.textContent = '유효하지 않은 이메일 형식입니다.';
      emailCheck.className = 'error';
      EmailIdV = 0;
      EmailDomainV = 0;
    }
  }

  EmailId.addEventListener("keyup", validationEmail);
  EmailDomain.addEventListener("keyup", validationEmail);

  RSFNumber.addEventListener("keyup", () => {
    const RSFNValue = RSFNumber.value;

    const todayYear = new Date().getFullYear();
    const todayYearTwoDigit = Number(String(todayYear).slice(-2));

    let year = parseInt(RSFNValue.substring(0,2));
    let month = parseInt(RSFNValue.substring(2,4));
    let day = parseInt(RSFNValue.substring(4));

    if(year > todayYearTwoDigit) {
      year = year + 1900;
    }
    else{
      year = year + 2000;
    }

    if(month > 12 && day > 31){
      RSNCheck.textContent = "유효하지 않은 생년월일입니다"
      RSNCheck.className = "error"
      RSFNumberV = 0;
    }
    else{
      birthYear.value = String(year);
      birthMonth.value = String(month);
      birthDay.value = String(day);
      RSNCheck.textContent = "올바른 생년월일형식입니다."
      RSFNumberV = 1;
    }
  });

  RSSNumber.addEventListener("keyup", () =>{
    let RSNValue = RSFNumber.value + RSSNumber.value;
    let sliceRSSValue = RSNValue.slice(0,-1);
    let sum = 0;
    let checkInt = [2,3,4,5,6,7,8,9,2,3,4,5]
    let checkValue = sliceRSSValue.split('');
    for (let i = 0; i < sliceRSSValue.length; i++) {
      let x = parseInt(checkValue[i]);
      sum = sum + x * checkInt[i];
    }

    let checkSum = (11 - (sum % 11)) % 10;

    if (checkSum != parseInt(RSNValue.slice(-1))) {
      RSNCheck.textContent = "주민등록번호가 유효하지 않습니다."
      RSNCheck.className = 'error'
      RSSNumberV = 0;
    }else{
      RSNCheck.textContent = "유효한 주민등록번호 입니다."
      RSNCheck.className = 'success'
      RSSNumberV = 1;
    }
  });

  const hobbyFuction = () => {
    const isAnyChecked = Array.from(hobby).some(checkbox => checkbox.checked);

    if (isAnyChecked) {
      // 하나라도 체크되어 있다면
      hobbyCheck.textContent = ""; // 에러 메시지 없음
      HobbyV = 1;
    } else {
      // 아무것도 체크되지 않았다면
      hobbyCheck.textContent = "취미를 하나 이상 선택해야 합니다.";
      hobbyCheck.className = 'error';
      HobbyV = 0;
    }
  }
hobby.forEach(checkbox => checkbox.addEventListener('change', hobbyFuction));

  textareaMine.addEventListener("keyup", () =>{
    if(textareaMine.value.length >= 10){
      textareaCheck.textContent = ""
      textareaV = 1;
    }
    else{
      textareaCheck.textContent = "자기 소개를 10자 이상 적으셔야 합니다."
      textareaCheck.className = 'error'
      textareaV = 0;
    }
  })

signupForm.addEventListener("submit", (e) => {
  console.log(IdV, PwV, PwCV, NameV, EmailIdV, EmailDomainV,RSFNumberV, RSSNumberV, HobbyV, textareaV);
  if((IdV && PwV && PwCV && NameV && EmailIdV &&EmailDomainV
    && RSFNumberV && RSSNumberV && HobbyV && textareaV) == 1){
    alert("회원가입 성공");
    form.submit();
  }else{
    alert("회원가입 양식을 다시 확인하세요.");
  }
})


  const searchPost = () => {
    new daum.Postcode({
      oncomplete: function(data) {
        // 팝업에서 검색결과 항목을 클릭했을때 실행할 코드를 작성하는 부분.

        // 각 주소의 노출 규칙에 따라 주소를 조합한다.
        // 내려오는 변수가 값이 없는 경우엔 공백('')값을 가지므로, 이를 참고하여 분기 한다.
        let addr = ''; // 주소 변수
        let extraAddr = ''; // 참고항목 변수

        //사용자가 선택한 주소 타입에 따라 해당 주소 값을 가져온다.
        if (data.userSelectedType === 'R') { // 사용자가 도로명 주소를 선택했을 경우
          addr = data.roadAddress;
        } else { // 사용자가 지번 주소를 선택했을 경우(J)
          addr = data.jibunAddress;
        }

        // 사용자가 선택한 주소가 도로명 타입일때 참고항목을 조합한다.
        if(data.userSelectedType === 'R'){
          // 법정동명이 있을 경우 추가한다. (법정리는 제외)
          // 법정동의 경우 마지막 문자가 "동/로/가"로 끝난다.
          if(data.bname !== '' && /[동|로|가]$/g.test(data.bname)){
            extraAddr += data.bname;
          }
          // 건물명이 있고, 공동주택일 경우 추가한다.
          if(data.buildingName !== '' && data.apartment === 'Y'){
            extraAddr += (extraAddr !== '' ? ', ' + data.buildingName : data.buildingName);
          }
          // 표시할 참고항목이 있을 경우, 괄호까지 추가한 최종 문자열을 만든다.
          if(extraAddr !== ''){
            extraAddr = ' (' + extraAddr + ')';
          }
          // 조합된 참고항목을 해당 필드에 넣는다.
        } else {
          extraAddr = '';
        }

        // 우편번호와 주소 정보를 해당 필드에 넣는다.
        document.getElementById("postcode").value = data.zonecode;
        document.getElementById("address").value = addr + extraAddr;
        // 커서를 상세주소 필드로 이동한다.
        document.getElementById("detailAddress").focus();
        if(document.getElementById("detailAddress").value  == null){
          postCheck.textContent("주소지를 입력하세요");
        }
      }
    }).open();
  }
