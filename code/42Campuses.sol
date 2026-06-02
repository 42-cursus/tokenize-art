// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {ERC721URIStorage} from "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import {Base64} from "@openzeppelin/contracts/utils/Base64.sol";

/// @title 42Campuses - ERC-721 NFT contract for the 42-Tokenize-Art project.
/// @notice Supports both IPFS-hosted campus NFTs and one fully on-chain NFT.
contract Campuses is ERC721, ERC721URIStorage, Ownable {
    uint256 private _nextTokenId;

    uint256 private constant ONCHAIN_TOKEN_ID = 0;
    bool private _onChainMinted;

    event NFTMinted(uint256 indexed tokenId, address indexed to, string uri);
    event OnChainNFTMinted(uint256 indexed tokenId, address indexed to);

    constructor(
        address initialOwner
    ) ERC721("42Campuses", "42CS") Ownable(initialOwner) {
        _nextTokenId = 1;
    }

    /// @notice Mint a regular IPFS-backed NFT.
    function safeMint(
        address to,
        string memory uri
    ) public onlyOwner returns (uint256) {
        require(bytes(uri).length > 0, "URI empty");
        uint256 tokenId = _nextTokenId++;
        _safeMint(to, tokenId);
        _setTokenURI(tokenId, uri);
        emit NFTMinted(tokenId, to, uri);
        return tokenId;
    }

    /// @notice Mint the special fully on-chain NFT once.
    function mintOnChain(address to) public onlyOwner returns (uint256) {
        require(
            !_onChainMinted,
            "On-chain token already minted, only one allowed"
        );
        _onChainMinted = true;
        _safeMint(to, ONCHAIN_TOKEN_ID);
        emit OnChainNFTMinted(ONCHAIN_TOKEN_ID, to);
        return ONCHAIN_TOKEN_ID;
    }

    /// @notice Returns token metadata URI.
    function tokenURI(
        uint256 tokenId
    ) public view override(ERC721, ERC721URIStorage) returns (string memory) {
        _requireOwned(tokenId);

        if (tokenId == ONCHAIN_TOKEN_ID) {
            return _onchainTokenURI(); // On chain path
        }
        return super.tokenURI(tokenId); // IPFS path
    }

    /// @notice Builds metadata JSON fully on-chain.
    function _onchainTokenURI() internal pure returns (string memory) {
        string memory image = string.concat(
            "data:image/png;base64,",
            _onchainImage()
        );

        bytes memory json = abi.encodePacked(
            '{"name":"42 Campuses World",',
            '"description":"A unique on-chain NFT representing the world of 42 campuses.",',
            '"image":"',
            image,
            '",',
            '"attributes":[',
            '{"trait_type":"Storage","value":"On-Chain"},',
            '{"trait_type":"Artist","value":"croy"}',
            "]}"
        );

        return
            string.concat("data:application/json;base64,", Base64.encode(json));
    }

    /// @notice Returns true if tokenId is the special on-chain token.
    function isOnChainToken(uint256 tokenId) public pure returns (bool) {
        return tokenId == ONCHAIN_TOKEN_ID;
    }

    /// @notice Returns whether the special on-chain NFT has already been minted.
    function onChainMinted() public view returns (bool) {
        return _onChainMinted;
    }

    /// @notice Returns the next token ID that will be used for IPFS-backed mints.
    function currentTokenId() public view returns (uint256) {
        return _nextTokenId;
    }

    function supportsInterface(
        bytes4 interfaceId
    ) public view override(ERC721, ERC721URIStorage) returns (bool) {
        return super.supportsInterface(interfaceId);
    }

    /// @notice Returns the base64-encoded PNG data for the special on-chain NFT.
    function _onchainImage() internal pure returns (string memory) {
        return
            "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";
    }
}
