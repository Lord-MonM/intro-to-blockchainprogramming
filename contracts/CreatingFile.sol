// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract CreateFile{
    
    uint[] public numbers = [1,2,3,4,5];
    uint256 public sum;
    uint256 public average;

    // uint256 public number = 1;



    // function add_num() external {
    //      number++;
    // }

    // function show_num() public  view returns(uint256){
    //     return number;
    // }

    function avg_numbers() external {
        for(uint i = 0; i < numbers.length; i++){
            sum = sum + numbers[i];
            average = sum/numbers.length;
        }
    }

    function get_avg() public view returns(uint256){
        return average;
    }

}