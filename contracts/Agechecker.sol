// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract AgeChecker{

    string public  message;
    uint256 public validAge = 18;
    
    
    function age_checker(uint256 age) public {
       if (age < validAge) {
          message = "Sorry come back in few years time";
       }else {
        message = "You are qualified";
       }
    }
}