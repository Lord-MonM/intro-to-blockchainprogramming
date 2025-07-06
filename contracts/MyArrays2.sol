// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.0 < 0.9.0;

// Create an array with 5 elements, 
// the elements should be 1,2,3,4,5 and 
// iterate through the array then change the initial values to 6,7,8,9,10.

// Create a function that reads the value of a variable.

//Create a function that adds value to a variable.



contract ArrayAssignment{
   uint[] public dynamicSizedArr = [1,2,3,4,5];
   uint[5] public fixedSizedArr = [1,2,3,4,5];
//    uint256 value = 7;


// function remove_fixedSizedArr(uint256 index) external {
//     delete fixedSizedArr[index];
// }

// function view_fixedSizedArr(uint256 index) public view returns(uint256){
//     return fixedSizedArr[index];
// }

function remove_dynamicArr() external  {
    dynamicSizedArr.pop();
}

function view_dynamicArr() public view returns(uint[] memory){
    return dynamicSizedArr;
}



//    function change_array_values() external  {
//         for(uint256 i = 0; i < numbers.length; i++) 
//         {
//             numbers[i] = 6+i;
//         }
//    }

//    function view_numbers_array() external view returns(uint[] memory) {
//       return numbers;
//    }

//    function read_value() external view returns(uint256) {
//     return value;
//    }

//    function add_value(uint val) external  {
//      value += val;
//    }


}