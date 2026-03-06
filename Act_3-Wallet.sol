// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract WalletBalances {

    // Mapping of address to balance
    mapping(address => uint) public balances;

    // Deposit function
    function deposit(uint amount) public {
        balances[msg.sender] += amount;
    }

    // Get balance of a specific user
    function getBalance(address user) public view returns (uint) {
        return balances[user];
    }

    // Reset your own balance
    function resetMyBalance() public {
        balances[msg.sender] = 0;
    }
}
