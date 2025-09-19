// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Test, console} from "forge-std/Test.sol";
import {Counter} from "../src/Counter.sol";
import {IChat} from "../src/interface/IChat.sol";
import {Chat} from "../src/contract/Chat.sol";

contract ChatTest is Test {
    IChat public chat;

    function setUp() public {
        // chat = IChat(address(new Chat()));
        
        chat = new Chat();
    }

    function test_regiserUser() public {
        chat.registerUser("Ola");
        IChat.User memory user = chat.getUser(address(this));
        assertEq(user.userAddress, address(this));
        console.log(user.userAddress);
        console.log(user.username);
        assertEq(bytes(user.username), bytes("Ola.ogt"));
    }

   
}

contract CounterTest is Test {
    Counter public counter;

    function setUp() public {
        counter = new Counter();
        counter.setNumber(0);
    }

    function test_Increment() public {
        counter.increment();
        assertEq(counter.number(), 1);
    }

    function testFuzz_SetNumber(uint256 x) public {
        counter.setNumber(x);
        assertEq(counter.number(), x);
    }
}
