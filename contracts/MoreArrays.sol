// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.0 <0.9.0;

contract MoreArrays {
    
    uint[] public dynamicArr = [1,2,3,4,5];
    uint[5] public fixedSizedArr = [1,2,3,4,5];

    function delete_dynamicArr() external {
        dynamicArr.pop();
    }

    function delete_fixedSizedArr(uint256 index) external  {
        delete fixedSizedArr[index];
    }

    function view_fixedSizedArr(uint256 index) external view returns(uint256) {
        return fixedSizedArr[index];
    }

    function view_dynamicArr() external view returns(uint[] memory){
        return dynamicArr;
    }
}