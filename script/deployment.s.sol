// pragma solidity ^0.8.13;

// import {Script, console} from "forge-std/Script.sol";
// import {Chat} from "../src/contract/Chat.sol";
// import {Chainlink} from "../src/contract/Chainlink.sol";


// contract DeploymentScript is Script {
//     Chat public chat;
//     Chainlink public chainlink;

//     function setUp() public {}

//     function run() public {
//         vm.startBroadcast();

//         chat = new Chat();
//         chainlink = new Chainlink(address(0x5fb1616F78dA7aFC9FF79e0371741a747D2a7F22), address(0x694AA1769357215DE4FAC081bf1f309aDC325306));
//         console.log("Chat deployed to:", address(chat));                
//         console.log("Chainlink deployed to:", address(chainlink));

//         vm.stopBroadcast();
//     }
// }

// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Script, console} from "forge-std/Script.sol";
import {Chat} from "../src/contract/Chat.sol";
import {Chainlink} from "../src/contract/Chainlink.sol";

contract DeploymentScript is Script {
    Chat public chat;
    Chainlink public chainlink;

    function setUp() public {}

    function run() public {
        vm.startBroadcast();

        chat = new Chat();
        console.log("Chat deployed to:", address(chat));

        chainlink = new Chainlink(
            address(0x5fb1616F78dA7aFC9FF79e0371741a747D2a7F22), // BTC/ETH feed
            address(0x694AA1769357215DE4FAC081bf1f309aDC325306)  // ETH/USD feed
        );
        console.log("Chainlink deployed to:", address(chainlink));

        vm.stopBroadcast();

        // Verify both contracts
        verifyWithRetry(address(chat), "src/contract/Chat.sol:Chat");
        verifyWithRetry(address(chainlink), "src/contract/Chainlink.sol:Chainlink");
    }

    function verifyWithRetry(address _addr, string memory _contract) internal {
        string ;
        cmds[0] = "forge";
        cmds[1] = "verify-contract";
        cmds[2] = vm.toString(_addr);
        cmds[3] = _contract;
        cmds[4] = "--etherscan-api-key";
        cmds[5] = vm.envString("ETHERSCAN_API_KEY");
        cmds[6] = "--chain";
        cmds[7] = "sepolia";

        // Keep retrying until success
        for (uint256 i = 0; i < 5; i++) {
            try vm.ffi(cmds) {
                console.log("Verification successful for", _addr);
                return;
            } catch {
                console.log("Verification pending for", _addr, "retrying...");
                vm.sleep(15); // wait 15s before retry
            }
        }

        console.log("Verification may still be pending for", _addr, "check manually on Etherscan.");
    }
}
