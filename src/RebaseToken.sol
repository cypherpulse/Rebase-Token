// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";

contract RebaseToken is ERC20 {
    constructor(uint256 initialSupply) ERC20("Rebase Token", "RBT") {
        _mint(msg.sender, initialSupply);
    }
}
