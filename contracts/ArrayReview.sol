// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract ArrayReview{
    // uint256 public number = 10, 12;
    uint256 public num = 89.0;
    uint[]  number = [1, 2, 3, 4, 5,6,7];
    uint[2] public numbers = [10, 4];

    function add_dynamic_values(uint256 val) external  {
        number.push(val);
    }

    function get_dynamic_values() public view returns(uint[] memory){
        return number;
    }

    function add_fixed_values(uint256 index, uint value) public {
        numbers[index] = value;
    }

    function get_fixed_values(uint256 index) public view returns(uint256){
        return numbers[index];
    }



}