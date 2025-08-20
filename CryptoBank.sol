// SPDX-License-Identifier: LGPL-3.0-only

pragma solidity 0.8.30;

contract CryptoBank {
    
    address public owner;
    uint256 public maxBalance;
    mapping(address => uint256) public userBalance;
    bool public frozen;

    event Deposit(address _address, uint256 _amount);
    event Withdraw(address _address, uint256 _amount);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not allowed");
        _;
    }

    modifier maxBalanceReached() {
        require(userBalance[msg.sender] + msg.value <= maxBalance, "Max balance reached");
        _;
    }

    modifier notEnoughBalance(uint256 _amount) {
        require(_amount <= userBalance[msg.sender], "Not enough balance");
        _;
    }

    modifier notFrozen() {
        require(!frozen, "The contract is frozen");
        _;
    }

    constructor(address _owner, uint256 _maxBalance, bool _frozen) {
        owner = _owner;
        maxBalance = _maxBalance;
        frozen = _frozen;
    }

    function deposit() public payable maxBalanceReached() notFrozen() {
        userBalance[msg.sender] += msg.value;

        emit Deposit(msg.sender, msg.value);
    }

    function withdraw(uint256 _amount) public notEnoughBalance(_amount) notFrozen() {
        // Update userBalance
        userBalance[msg.sender] -= _amount;

        // Do the transfer
        (bool success,)= msg.sender.call{value: _amount}("");
        require(success, "Transfer failed");

        emit Withdraw(msg.sender, _amount);
    }

    function transferOwner(address _owner) public onlyOwner() {
        owner = _owner;
    }

    function modifyMaxBalance(uint256 _maxBalance) public onlyOwner() {
        maxBalance = _maxBalance;
    }

    function changeStatus() public onlyOwner() {
        frozen = !frozen;
    }
}