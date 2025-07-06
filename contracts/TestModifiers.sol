// SPDX-License-Identifier: GPL-3.0
pragma solidity >=0.8.2 <0.9.0;

contract TestModifiers{
    address private owner;

    constructor(){
        owner = msg.sender;
    }

    modifier onlyOwner(address addr){
        require(owner == addr, "Only owner can access function");
        _;
    }

    function restrictOwner() public view onlyOwner(msg.sender) returns (address) {
        return owner;
    }

    function withdraw() public view onlyOwner(msg.sender) returns (address) {
        return address(0);
    }
}