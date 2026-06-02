// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {ERC721URIStorage} from "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";

/// @title 42Campuses - ERC-721 NFT contract for the 42-Tokenize-Art project.
/// @notice Each token represents a unique campus-themed NFT
contract Campuses is ERC721, ERC721URIStorage, Ownable {
    /// @notice Internal counter for the next token ID.
    /// @dev    Starts at 0 and increments on each mint.
    uint256 private _nextTokenId;

    /// @notice Emitted when a new NFT is minted.
    /// @param  tokenId  The ID of the minted token.
    /// @param  to       The address that received the token.
    /// @param  uri      The IPFS metadata URI of the token.
    event NFTMinted(uint256 indexed tokenId, address indexed to, string uri);

    /// @notice Initializes the contract with a name, symbol, and owner.
    constructor(
        address initialOwner
    ) ERC721("42Campuses", "42CS") Ownable(initialOwner) {}

    /// @notice Mints a new NFT to a specified address with a metadata URI.
    /// @dev    Only callable by the contract owner (onlyOwner modifier).
    /// @param  to    The address to receive the minted token.
    /// @param  uri   The IPFS URI pointing to the token's metadata JSON.
    /// @return tokenId The ID of the newly minted token.
    function safeMint(
        address to,
        string memory uri
    ) public onlyOwner returns (uint256) {
        uint256 tokenId = _nextTokenId++;
        _safeMint(to, tokenId);
        _setTokenURI(tokenId, uri);
        emit NFTMinted(tokenId, to, uri);
        return tokenId;
    }

    /// @notice Returns the metadata URI for a given token ID.
    /// @dev    Required override resolving the diamond inheritance between
    ///         ERC721 and ERC721URIStorage.
    /// @param  tokenId  The ID of the token.
    /// @return The token's metadata URI string.
    function tokenURI(
        uint256 tokenId
    ) public view override(ERC721, ERC721URIStorage) returns (string memory) {
        return super.tokenURI(tokenId);
    }

    /// @notice Returns the metadata URI for a given token ID.
    /// @dev    Required override resolving the diamond inheritance between
    ///         ERC721 and ERC721URIStorage.
    /// @param  tokenId  The ID of the token.
    /// @return The token's metadata URI string.
    function tokenURI(
        uint256 tokenId
    ) public view override(ERC721, ERC721URIStorage) returns (string memory) {
        if (tokenId == ONCHAIN_TOKEN_ID) {
            return _onchainTokenURI(); // _ is a convention for internal functions
        }
        return super.tokenURI(tokenId); // IPFS path
    }

    /// @return The next token ID to be assigned (total minted count).
    /// @dev    Useful for frontends and evaluations to know the supply.
    function currentTokenId() public view returns (uint256) {
        return _nextTokenId;
    }

    /// @notice Checks if a contract implements a given interface.
    /// @dev    Required override resolving the diamond inheritance between
    ///         ERC721 and ERC721URIStorage.
    /// @param  interfaceId  The interface identifier (bytes4).
    /// @return true if the interface is supported, false otherwise.
    function supportsInterface(
        bytes4 interfaceId
    ) public view override(ERC721, ERC721URIStorage) returns (bool) {
        return super.supportsInterface(interfaceId);
    }
}
