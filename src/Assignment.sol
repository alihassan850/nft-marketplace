// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";
import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
contract PaymentToken is ERC20 {
    constructor(address creator) ERC20("Payment Token","PAY") { _mint(creator,100_000 ether); }
}
contract Collection is ERC721,Ownable {
    uint256 public nextId;
    constructor(address admin) ERC721("Collection","COL") Ownable(admin) {}
    function mint(address to) external onlyOwner returns(uint256 id) { id=++nextId; _safeMint(to,id); }
}
contract Marketplace is ReentrancyGuard {
    using SafeERC20 for IERC20;
    IERC20 public immutable token;
    Collection public immutable nft;
    address public immutable treasury;
    uint256 public constant PRICE=5 ether;
    event Purchased(address indexed buyer,uint256 indexed id,uint256 price);
    constructor(IERC20 t,Collection n,address recipient) { require(recipient!=address(0)); token=t; nft=n; treasury=recipient; }
    function buy() external nonReentrant returns(uint256 id) { token.safeTransferFrom(msg.sender,treasury,PRICE); id=nft.mint(msg.sender); emit Purchased(msg.sender,id,PRICE); }
}
