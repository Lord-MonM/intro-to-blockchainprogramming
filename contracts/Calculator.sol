// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract Calculator{

    uint result;

    function add(uint256 num1, uint num2 ) public {
        result = num1 + num2;
    }
    function subtract(uint256 num1, uint num2) public {
        result = num1 - num2;
    }
    function multiply(uint256 num1, uint num2) public {
        result = num1 * num2;
    }
    function divide(uint256 num1, uint num2) public {
        result = num1 / num2;
    }
    function get() public  view returns (uint256) {
        return result;
    }
}