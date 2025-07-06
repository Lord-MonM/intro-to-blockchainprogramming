// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract Mywork{
   uint[3] public numbers= [1,2,3];
   
   uint public sum;
   uint256 public avg;
    
 function avg_numbers() external {
        for (uint256 i; i < numbers.length; i++) 
        {
            sum = sum + numbers[i]; 
            avg = sum/numbers.length;
        }
 }

 function get_avg_value() public view returns(uint256){
        return avg;
    }
}