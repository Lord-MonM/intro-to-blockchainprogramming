// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract Controlflows{
    string public mineral = "Sprite";
    string public  message;
    uint256 public summation = 0;

    function buy_mineral(string memory availMineral) public {
        if(keccak256(abi.encodePacked(mineral))==keccak256(abi.encodePacked(availMineral))) {
            message = "Buy Sprite";
        }else if(keccak256(abi.encodePacked(availMineral))==keccak256(abi.encodePacked("water"))){
            message = "Buy water";
        }
        else {
            message = "You can't buy this mineral!";
        }
    }

}

