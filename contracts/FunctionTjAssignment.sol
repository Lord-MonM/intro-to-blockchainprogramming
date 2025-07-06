// SPDX-License-Identifier: GPL-3.0

pragma solidity >0.8.2 <0.9.0;

// TASK 2
// create a function that 
// reads the value of a variable.

// TASK 3
// Create a function 
//that adds value to a variable
contract FunctionTask{
    uint256 value;

    function read_value() public view returns(uint256){
        return value;
    }

    function add_value(uint256 val) external {
        value += val;
    }
}