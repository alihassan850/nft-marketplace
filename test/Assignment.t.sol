// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import "../src/Assignment.sol";

contract AssignmentTest is Test {
    function testPurchase() public {
        address buyer=makeAddr("buyer"); address treasury=makeAddr("treasury");
        PaymentToken t=new PaymentToken(buyer); Collection n=new Collection(address(this)); Marketplace m=new Marketplace(t,n,treasury); n.transferOwnership(address(m));
        vm.prank(buyer); vm.expectRevert(); m.buy();
        vm.startPrank(buyer); t.approve(address(m),5 ether); uint256 id=m.buy(); vm.stopPrank();
        assertEq(t.balanceOf(treasury),5 ether); assertEq(n.ownerOf(id),buyer);
    }
}
