// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract TestingLoops{

    uint256 public summation = 0;
    uint256 public num = 0;
    
    function testing_for_loops() public {
        for (uint256 i = 1 ; i <= 5; i++) 
        {
            summation += i;
        }
    }

    function testing_while_loops() external   returns(uint256){
        while (num < 10){
            summation += num;
            num++;
        }

        return summation;
    }



}