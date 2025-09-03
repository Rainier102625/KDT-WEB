// // var sum = 0
// //   function addNumber(){
// //     sum = 10 + 20
// //     result = 10 * 20
// //   }
// //   addNumber()
// // console.log(sum)
// // console.log(result)
//
// // var seed = 3;
// //
// // for(let i = 0; i < 10; i++) {
// //   var seed = 5;
// //   var result = seed * i;
// //   console.log(result);
// // }
// // console.log(seed);
// // console.log(result);
//
// // let sum = function(a,b){
// //   return a + b;
// // }
// // document.write(`함수 실행 결과:${sum(10,20)}`)
//
// const hi = function(){
//   return "해위"
// }
//
// const hi1 = () => {
//   return "해위해위"
// }
//
// const hi2 = () => "해위해위해위"
//
// let hi3 = function(user){
//   document.write(user + "님, 안녕하세요?");
// }
//
// let hi4 = user=> {
//   document.write(`${user}님 , 안녕하세요`)
// }
//
// let hi5 = function(a,b){
//   return a+b
// }
//
// let hi6 = (a,b) => a + b;
//
// console.log(hi())
// console.log(hi1)
// console.log(hi2)
// console.log(hi3('asd'))
// console.log(hi4('ccc'))
// console.log(hi5(1,2))
// console.log(hi6(2,3))

// // 백그라운드 컬러 변경
// function changeBG(color) {
//   document.bgColor = color;
// }

// function findSubject(){
//   let arrRadio = document.getElementsByTagName("input");
//
//   for (let i = 0; i < arrRadio.length; i++) {
//     if (arrRadio[i].type == "radio"  && arrRadio[i].checked) {
//       alert(arrRadio[i].value + " Selected");
//       break;
//     }
//   }
// }
// function makeFriends(){
//   let myFriends = window.prompt("친구가 몇명인가요?", "");
//
//   for(var i = 0; i < myFriends.length; i++){}
// }

// let arrayWindowVersion = []
// let arrayOfficeVersion = []
//
// arrayWindowVersion.push("윈도우 2000");
// arrayWindowVersion.push("윈도우 XP");
// arrayWindowVersion.push("윈도우 비스타");
//
// arrayWindowVersion.push("오피스 XP");
// arrayWindowVersion.push("오피스 2003");
// arrayWindowVersion.push("오피스 2007");
//
// function setVersion(){
//   let objProduct = document.getElementById("product");
//   let objVersion = document.getElementById("version");
//
//   let selectedValue = objProduct.options[objVersion.selectedIndex].value;
//
//   while(objVersion.options.length > 1) {
//     objVersion.options[1] = null;
//   }
//
//   switch(selectedValue) {
//     case "Window":
//       for(var i = 0; i < arrayWindowVersion.length; i++) {
//         objVersion.options[objVersion.options.length];
//         new Option(arrayWindowVersion[i],arrayWindowVersion[i]);
//       }
//       break;
//     case "Office":
//       for(var i = 0; i < arrayOfficeVersion.length; i++) {
//         objVersion.options[objVersion.options.length];
//         new Option(arrayOfficeVersion[i],arrayOfficeVersion[i]);
//       }
//       break;
//   }
// }

let array = new Array();

let arrayInputId = document.getElementById('arrayInput');

let arrayResultId = document.getElementById('arrayResult');

let addButton = () => {
  let x = arrayInputId.value
  array.push(parseInt(x));
  arrayInputId.value = "";
  dispArray();
}

let dispArray = () => {
  arrayResultId.textContent = array.join( );
}

let shift = () => {
  array.shift();
  dispArray();
}

let Pop = () => {
  array.pop();
  dispArray();
}

let Reverse = () => {
  array.reverse();
  dispArray();
}

let Sort = () => {
  array.sort((a, b) => a - b);
  dispArray();
}

let Slice = () => {
  array = array.slice(0,arrayInputId.value);
  dispArray();
}



