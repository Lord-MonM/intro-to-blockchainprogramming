// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract Myfunction{

    uint256 public myBalance;

    //adds users current balance fees to their balance
    function input_balance(uint256 currentBalance) external {
        myBalance += currentBalance;
    }

    //assigns users payable fees to their balance and returns it
    function balance_value() external payable returns(uint256){
        myBalance = msg.value;
        return myBalance;
    }
    
    // returns users balance
    function view_balance() external view  returns (uint256){
        return myBalance;
    }

}