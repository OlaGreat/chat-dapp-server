// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

library Error {
    error Unauthorized();
    error InvalidInput(string reason);
    error UserNotFound(address user);
    error MessageNotFound(uint256 messageId);
    error AlreadyExists(string entity);
    error OperationFailed(string reason);
}