// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "../interface/IChat.sol";
contract Chat is IChat {


    Message[] public allMessages;
    GroupMessage[] public allGroupmessages;
    User[] public allUsers;

    mapping(uint256 => GroupMessage) groupmessages;
    mapping(uint256 => Message) messages;
    mapping(address => User) public users;
    mapping(bytes32 => address) ensName;

    uint256 messageId;
    uint256 groupmessageId;
    uint256 userId;
    string domainName = ".ogt";

   
    

    function registerUser(string memory _username) external {
        uint256 _userId = userId++;
        string memory username; 
        bytes32 key = keccak256(abi.encode(_username));
        require(bytes(_username).length != 0, Error.InvalidInput("Username cannot be empty"));
        username = string(abi.encodePacked(_username, domainName));
        require(users[msg.sender].userAddress == address(0), Error.AlreadyExists("address already registered"));
        require(bytes(username).length <= 25, Error.InvalidInput("Username too long"));
        require(ensName[key] == address(0), Error.AlreadyExists("Username already exists"));
        
        User memory user = User(msg.sender, username, _userId);
        allUsers.push(user);    
        users[msg.sender] = user;
        ensName[key] = msg.sender;
        emit UserRegistered(msg.sender, username, _userId);    
    }

    function sendMessage(string calldata _content, address _to) external {
        require(users[msg.sender].userAddress != address(0), Error.OperationFailed("Please register to send message"));
        uint256 _id = messageId++;
        Message memory message = Message(msg.sender, _content, block.timestamp, _id, _to);
        allMessages.push(message);
        messages[_id] = message;
        emit MessageSent(msg.sender, _content, block.timestamp, _to);
    }

    function sendGroupMessage(string calldata _content) external {
        uint256 _id = groupmessageId++;
        GroupMessage memory groupmessage = GroupMessage(msg.sender, _content, block.timestamp, _id);
        allGroupmessages.push(groupmessage);
        groupmessages[_id] = groupmessage;
        emit GroupMessageSent(msg.sender, _content, block.timestamp);
    }

    function getMessage(uint256 _index) external view returns (Message memory) {
        require(_index < allMessages.length, Error.MessageNotFound(_index));   
        Message storage message = allMessages[_index];
        return message;
    }

    function getGroupMessage(uint256 _index) external view returns (GroupMessage memory) {
        require(_index < allGroupmessages.length, Error.MessageNotFound(_index));   
        GroupMessage storage groupmessage = allGroupmessages[_index];
        return groupmessage;
    }

    function getUser(address _userAddress) external view returns (User memory) {
        require(users[_userAddress].userAddress != address(0), Error.UserNotFound(_userAddress));
        return users[_userAddress];
    }

    function getAllGroupMessages() external view returns (GroupMessage[] memory) {
        return allGroupmessages;
    }       

    function getAllUsers() external view returns (User[] memory) {
        return allUsers;
    }
    

    function getAllMessages() external view returns (Message[] memory) {
        return allMessages;
    }

    function getMessagesCount() external view returns (uint256) {
        return allMessages.length;
    }
}