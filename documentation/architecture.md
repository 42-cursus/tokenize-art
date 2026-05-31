# Project Architecture

## Overview
The TokenizeArt project is designed to be a standard ERC-721 implementation allowing for the minting of custom NFTs.

## Smart Contract
- **Language**: Solidity (^0.8.20+)
- **Inheritance**: Uses OpenZeppelin's `ERC721`, `ERC721URIStorage`, and `Ownable` extensions to ensure security and standardization.
- **Environment**: Developed and deployed via **Remix IDE** targeting the Ethereum Sepolia Testnet.

## Off-Chain Storage
To ensure the NFT data is immutable and decentralized:
- **IPFS** is used to store both the raw image asset and the ERC-721 standard `metadata.json`.
- The Smart Contract simply stores a pointer (`tokenURI`) to the IPFS metadata file.

## Ownership & Access Control
- The contract uses OpenZeppelin's `Ownable` modifier to restrict who can mint tokens (or alternatively, if it's a public mint, allows users to mint while the owner retains admin controls).
