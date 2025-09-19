// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../library/Error.sol";

interface IChat {
    struct Message {
        address sender;
        string content;
        uint256 timestamp;
        uint256 id;
        address To;
    }


    struct User {
        address userAddress;
        string username;
        uint256 id;
    }

    struct GroupMessage {
        address sender;
        string content;
        uint256 timestamp;
        uint256 id;
    }    
    
    
    event MessageSent(address indexed sender, string content, uint256 timestamp, address indexed to);
    event UserRegistered(address indexed userAddress, string username, uint256 id);
    event GroupMessageSent(address indexed sender, string content, uint256 timestamp);

    function registerUser(string memory _username) external;

    function sendMessage(string calldata _content, address _to) external; 

    function sendGroupMessage(string calldata _content) external; 
    function getMessage(uint256 _index) external view returns (Message memory);
    function getMessagesCount() external view returns (uint256);
    function getGroupMessage(uint256 _index) external view returns (GroupMessage memory);

    function getUser(address _userAddress) external view returns (User memory); 

    function getAllGroupMessages() external view returns (GroupMessage[] memory);
    function getAllUsers() external view returns (User[] memory); 

    function getAllMessages() external view returns (Message[] memory); 
}