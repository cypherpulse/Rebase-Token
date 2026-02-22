// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "src/RebaseToken.sol";

contract RebaseTokenTest is Test {
    RebaseToken token;

    function setUp() public {
        token = new RebaseToken(1_000_000 ether);
    }

    function testInitialSupply() public {
        assertEq(token.totalSupply(), 1_000_000 ether);
        assertEq(token.balanceOf(address(this)), 1_000_000 ether);
    }

    function testTransfer() public {
        address recipient = address(0xBEEF);
        token.transfer(recipient, 100 ether);
        assertEq(token.balanceOf(recipient), 100 ether);
        assertEq(token.balanceOf(address(this)), 1_000_000 ether - 100 ether);
    }
}
