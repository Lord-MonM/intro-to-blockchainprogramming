// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.0 <0.9.0;

contract ArrayStrings{
    string[] public minerals = ["coke","fanta","sprite"];
    string public message;

    function buy_mineral(string memory mineral) external  {
        for (uint256 i; i < minerals.length ; i++) 
        {
            if(keccak256(abi.encodePacked(mineral))==keccak256(abi.encodePacked(minerals[i]))) {
                message = string(abi.encodePacked("Buy ", minerals[i]));
                break;
            }else {
                message = string(abi.encodePacked("we don't have ", mineral, " in stock "));
            }
        }  
    }

    function delete_mineral(string memory mineral) external  {
       for (uint256 i; i < minerals.length ; i++) 
        {
            if(keccak256(abi.encodePacked(mineral))==keccak256(abi.encodePacked(minerals[i]))) {
                delete minerals[i];
                message = string(abi.encodePacked(mineral, " removed "));
                break;
            }else {
                message = string(abi.encodePacked("we don't have ", mineral, " in stock "));
            }
        }  
    }

    function add_minerals(string memory mineral) external {
        minerals.push(mineral);
    }

    function view_minerals() public view returns(string[] memory){
        return minerals;
    }

}