// SPDX-License-Identifier: AGPL-3.0-only
pragma solidity ^0.8.24;

import {Script, console} from "forge-std/Script.sol";
import {Kage} from "../src/Kage.sol";

/// forge script script/Deploy.s.sol --rpc-url <rpc> --broadcast --private-key <key>
contract Deploy is Script {
    function run() external returns (Kage kage) {
        vm.startBroadcast();
        kage = new Kage();
        vm.stopBroadcast();
        console.log("Kage deployed at", address(kage));
    }
}
