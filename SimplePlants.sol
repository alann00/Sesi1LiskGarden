// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract simpleplants {
    string public plantname;
    uint256 public waterlevel;
    bool public isAlive;
    address public owner;
    uint256 public plantedtime;

    constructor() {
    plantname = "Rose";
    waterlevel = 100;
    isAlive = true;
    owner = msg.sender;
    plantedtime = block.timestamp;
    }

    function water() public {
        waterlevel = 100;
    }

    function getAge () public view returns (uint256){
        return block.timestamp - plantedtime;
    }
}