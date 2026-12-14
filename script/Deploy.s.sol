// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Script, console2} from "forge-std/Script.sol";
import "../src/Assignment.sol";
contract Deploy is Script {
    function run() external {
        vm.startBroadcast();
        PaymentToken t=new PaymentToken(msg.sender); Collection n=new Collection(msg.sender);
        Marketplace m=new Marketplace(t,n,msg.sender); n.transferOwnership(address(m));
        console2.log("Payment token",address(t)); console2.log("NFT",address(n)); console2.log("Marketplace",address(m));
        vm.stopBroadcast();
    }
}
