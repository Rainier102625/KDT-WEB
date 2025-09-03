document.addEventListener('DOMContentLoaded', function() {
  // 1. 필요한 HTML 요소들을 변수에 할당
  const resultDisplay = document.getElementById('result');
  const buttons = document.querySelectorAll('.btn');

  // 2. 계산기의 현재 상태를 저장하는 객체 (계산기의 뇌)
  const calculator = {
    displayValue: '0',
    firstNumber: null,
    isWaitingForSecondNumber: false,
    operator: null,
  };

  // 3. 화면 표시를 업데이트하는 함수
  // 즉시 실행 함수
  (function() {
    resultDisplay.value = calculator.displayValue;
  }());

 // 페이지 로딩 시 초기 화면('0')을 표시

  // 4. 모든 버튼에 클릭 이벤트 리스너를 추가
  buttons.forEach(button => {
    button.addEventListener('click', () => {
      const buttonValue = button.textContent;
      const buttonType = button.classList;

      // 클릭된 버튼의 종류에 따라 적절한 함수를 호출
      if (buttonType.contains('operator')) {
        handleOperator(buttonValue);
      } else if (buttonType.contains('sci-operator')) {
        handleScientificOperator(buttonValue);
      } else if (buttonType.contains('equals')) {
        handleEquals();
      } else if (buttonType.contains('clear')) {
        resetCalculator();
      } else if (buttonValue === '.') {
        inputDecimal(buttonValue);
      } else {
        inputDigit(buttonValue);
      }
      // 모든 작업 후에는 항상 화면을 업데이트
      // 즉시 실행 함수로 변경
      (function() {
        resultDisplay.value = calculator.displayValue;
      }());
    });
  });

  // 5. 숫자 버튼을 처리하는 함수
  // 익명 함수
  const inputDigit = function(digit) {
    const { displayValue, isWaitingForSecondNumber } = calculator;

    if (isWaitingForSecondNumber) {
      // 연산자 버튼을 누른 직후라면, 새로 입력된 숫자로 화면을 교체
      calculator.displayValue = digit;
      calculator.isWaitingForSecondNumber = false;
    } else {
      // 그렇지 않다면, 기존 숫자에 이어 붙임
      calculator.displayValue = displayValue === '0' ? digit : displayValue + digit;
    }
  }

  // 6. 소수점 버튼을 처리하는 함수
  // 익명 함수
  const inputDecimal = function(dot) {
    // 두 번째 숫자를 기다리는 중에 소수점을 누르면 "0."으로 시작
    if (calculator.isWaitingForSecondNumber) {
      calculator.displayValue = '0.';
      calculator.isWaitingForSecondNumber = false;
      return;
    }
    // 이미 소수점이 있다면 추가하지 않음
    if (!calculator.displayValue.includes(dot)) {
      calculator.displayValue += dot;
    }
  }

  // 7. 일반 연산자(+, -, *, /, ^)를 처리하는 함수
  // 화살표 함수
  const handleOperator = nextOperator => {
    const { firstNumber, displayValue, operator } = calculator;
    const inputValue = parseFloat(displayValue);

    // 연산자를 연속으로 누르면 마지막 것으로 교체
    if (operator && calculator.isWaitingForSecondNumber) {
      calculator.operator = nextOperator;
      return;
    }

    // 첫 번째 숫자가 아직 없으면 현재 숫자를 첫 번째 숫자로 저장
    if (firstNumber === null) {
      calculator.firstNumber = inputValue;
    } else if (operator) {
      // 이미 연산자가 있으면 이전 계산을 먼저 수행 (연속 계산)
      const result = performCalculation[operator](firstNumber, inputValue);
      calculator.displayValue = String(result);
      calculator.firstNumber = result;
    }

    calculator.isWaitingForSecondNumber = true;
    calculator.operator = nextOperator;
  }

  // 8. 과학용 연산자(sin, cos, tan)를 처리하는 함수
  // 화살표 함수
  const handleScientificOperator = function (operator) {
    const inputValue = parseFloat(calculator.displayValue);
    let result = 0;

    // 중요: JavaScript 삼각함수는 라디안(Radian) 단위를 사용합니다.
    // 사용자가 입력한 각도(Degree)를 라디안으로 변환해야 합니다.
    const angleInRadians = inputValue * (Math.PI / 180);

    switch (operator) {
      case 'sin':
        result = Math.sin(angleInRadians);
        break;
      case 'cos':
        result = Math.cos(angleInRadians);
        break;
      case 'tan':
        result = Math.tan(angleInRadians);
        break;
      default:
        return;
    }

    calculator.displayValue = String(result);
    calculator.firstNumber = result; // 결과를 다음 계산의 첫 숫자로 사용 가능
    calculator.isWaitingForSecondNumber = true;
  }

  // 9. 실제 계산 로직이 담긴 객체
  const performCalculation = {
    '/': (first, second) => first / second,
    '*': (first, second) => first * second,
    '+': (first, second) => first + second,
    '-': (first, second) => first - second,
    '^': (first, second) => Math.pow(first, second),
  };

  // 10. '=' 버튼을 처리하는 함수
  // 화살표 함수
  const handleEquals = function () {
    const { firstNumber, displayValue, operator } = calculator;

    // 연산할 준비가 안됐으면 아무것도 하지 않음
    if (operator === null || calculator.isWaitingForSecondNumber) return;

    const secondValue = parseFloat(displayValue);
    const result = performCalculation[operator](firstNumber, secondValue);

    calculator.displayValue = String(result);
    // 계산 후 상태 초기화 (결과값은 firstNumber가 됨)
    calculator.firstNumber = result;
    calculator.operator = null;
    calculator.isWaitingForSecondNumber = true; // 계산 후 바로 연산자를 누를 수 있도록 함
  }

  // 11. 'C' 버튼 (초기화)을 처리하는 함수
  // 화살표 함수
  const resetCalculator = () => {
    calculator.displayValue = '0';
    calculator.firstNumber = null;
    calculator.isWaitingForSecondNumber = false;
    calculator.operator = null;
  }
});
