// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

contract ProfileStatus{
    struct Status{
        string name; 
        string message;
    }

    mapping (address => Status) private userStatus;

    function createOrUpdateStatus(string memory name, string memory message) public {
        userStatus[msg.sender].name = name; 
        userStatus[msg.sender].message = message;
    }

    function getStatus() public view returns (string memory name, string memory message){
        return (userStatus[msg.sender].name, userStatus[msg.sender].message);
    }
}