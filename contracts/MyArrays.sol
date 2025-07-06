// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract MyArray{
    
    //array declarations
    uint[2] public fixedSizedArrOne = [1,2];
    uint[2] public fixedSizedArrTwo;
    uint[] public  dynamicArrOne;
    uint[] public  dynamicArrTwo = [1,2,3];

    //adds values to dynamic array
    function add_values_dynamicArr(uint256 new_value) external {
        dynamicArrOne.push(new_value);
        dynamicArrTwo.push(new_value);
    }

    //adds values to fixed sized array
    function add_value_fixedSizedArr(uint256 index, uint256 new_value) external{
        fixedSizedArrOne[index] = new_value;
        fixedSizedArrTwo[index] = new_value;
        
    }

    // returns values from fixed sized array based on index number
    function get_fixedSizedArr(uint256 index) public view returns(uint256){
        // return fixedSizedArrTwo[index];
        return fixedSizedArrOne[index];
    }

   //returns elements in the dynamic array
    function get_dynamicArr() public view returns(uint[] memory){
        return  dynamicArrTwo;
    }

}