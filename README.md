# CryptoBank Smart Contract

Minimal custodial Ether vault with:
- Per-user balance cap (`maxBalance`)
- Global freeze switch (`frozen`)
- Owner-controlled parameters (cap, freeze, ownership transfer)

## State Variables
- `owner`: Admin address
- `maxBalance`: Max balance allowed per user (in wei)
- `userBalance(address)`: Mapping of deposited balances
- `frozen`: When true, deposit/withdraw are blocked

## Events
- `Deposit(address user, uint256 amount)`
- `Withdraw(address user, uint256 amount)`

## Modifiers
- `onlyOwner()`: Restricts to current owner
- `maxBalanceReached()`: Ensures new deposit does not exceed cap
- `notEnoughBalance(uint256 amount)`: Checks user has funds
- `notFrozen()`: Blocks while frozen

## Functions
- `constructor(address _owner, uint256 _maxBalance, bool _frozen)`
- `deposit() payable`: Add Ether subject to cap & not frozen
- `withdraw(uint256 amount)`: Withdraw own funds (checks-effects-interactions)
- `transferOwner(address newOwner)`: Change admin
- `modifyMaxBalance(uint256 newCap)`: Set new user cap
- `changeStatus()`: Toggle `frozen`

## Flow
1. Deploy specifying owner, cap, initial freeze state
2. Users call `deposit()` (if not frozen and within cap)
3. Users call `withdraw(amount)`
4. Owner can adjust cap or freeze in emergencies

## License
LGPL-3.0-only