// SPDX-License-Identifier: GPL- 3.0

pragma solidity >=0.8.2 <0.9.0;

// TASK 1
//Create an array with 5 elements, 
//the elements should be 1,2,3,4,5 and
//iterate through the array then 
// change the initial values to 6,7,8,9,10.
contract ArrayTask{
    uint[] public numbers = [1,2,3,4,5];


    function change_array_values() external {
        
        for (uint256 i = 0; i < numbers.length; i++) 
        {
            numbers[i]= 6+i;
        }
    }

    function get_array_values() public view returns(uint[] memory){
        return numbers;
    }
}