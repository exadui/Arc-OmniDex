// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721Enumerable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract AetherAgent is ERC721Enumerable, Ownable {
    struct AgentMeta {
        uint256 intelligence;
        uint256 credits;
        string modelHash;
    }

    mapping(uint256 => AgentMeta) public agentRegistry;
    uint256 private _tokenIds;

    constructor() ERC721("Aether Logic Agent", "AALA") {}

    function mintAgent(string memory _modelHash) external payable {
        require(msg.value >= 0.01 ether, "Insufficient mint fee");
        uint256 newItemId = _tokenIds++;
        _safeMint(msg.sender, newItemId);
        agentRegistry[newItemId] = AgentMeta(1, 100, _modelHash);
    }

    function addCredits(uint256 _tokenId) external payable {
        require(_exists(_tokenId), "Agent does not exist");
        agentRegistry[_tokenId].credits += (msg.value / 1e15);
    }

    function _exists(uint256 tokenId) internal view returns (bool) {
        return _ownerOf(tokenId) != address(0);
    }
}
