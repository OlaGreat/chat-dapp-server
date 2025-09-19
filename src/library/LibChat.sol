// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

library Chat{
    struct ChatStorage{
    Message[]  allMessages;
    GroupMessage[]  allGroupmessages;
    User[]  allUsers;
    mapping(uint256 => GroupMessage) groupmessages;
    mapping(uint256 => Message) messages;
    mapping(address => User)  users;
    uint256 messageId;
    uint256 groupmessageId;
    uint256 userId;
    }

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


    bytes32 constant CHAT_STORAGE_POSITION = keccak256("chat.storage.position");
    
    function chatStorage() internal pure returns (ChatStorage storage _chatStorage) {
        bytes32 position = CHAT_STORAGE_POSITION;
        assembly {
            _chatStorage.slot := position
        }
    }
}