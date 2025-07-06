// SPDX-License-Identifier: GPL-3.0
pragma solidity <=0.8.2 <0.9.0;

contract TestEvent {
    event AddNumber(uint256 indexed num, address addr);

    function calculate() public{
        emit AddNumber(10, msg.sender );
    }
}