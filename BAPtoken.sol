// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/*
Base Allocation Passport (BAP)
ERC20 Token
- Mintable (owner only)
- Burnable
- Ownable
- Fixed initial supply: 1,000,000,000
*/

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract BAPToken is ERC20, ERC20Burnable, Ownable {

    uint256 public constant INITIAL_SUPPLY = 1_000_000_000 * 10 ** 18;

    constructor() ERC20("Base Allocation Passport", "BAP") Ownable(msg.sender) {
        _mint(msg.sender, INITIAL_SUPPLY);
    }

    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}
