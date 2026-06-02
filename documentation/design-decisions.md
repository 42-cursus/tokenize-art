# Design Decisions

This document explains the choices made during the development of the TokenizeArt project, as required by the 42 subject.

## Why ERC-721?

The subject specifies we must respect the standard of the chosen blockchain. Since we target **Ethereum Sepolia**, **ERC-721** is the official standard for Non-Fungible Tokens. It provides `ownerOf`, `transferFrom`, and `safeTransferFrom` for interoperability with wallets and explorers.

## Why ERC721URIStorage Instead of Base ERC721?

The base `ERC721` contract only supports a global `_baseURI()`. Since each campus NFT has unique metadata on IPFS, we need per-token URIs. `ERC721URIStorage` provides `_setTokenURI(tokenId, uri)`.

## Why OpenZeppelin?

OpenZeppelin's contracts are industry-standard, audited implementations. Using them avoids common vulnerabilities (reentrancy, overflows, access control bugs) and ensures ERC-721 compliance.

## Why Ownable (onlyOwner)?

The subject asks us to "think about all aspects of security such as ownership or privileges." By using `onlyOwner` on both `safeMint` and `mintOnChain`, only the deployer can mint. This prevents unauthorized minting.

## Why IPFS for Campus NFTs?

The subject requires the NFT image to be "stored using distributed registry technology." IPFS provides content-addressed, decentralized storage. We use [Pinata](https://app.pinata.cloud/ipfs/files) for reliable pinning.

## Why On-Chain for Token 0?

This implements the **bonus** "NFT Inscriptions" requirement. Token 0 stores both its image and metadata directly in the smart contract as base64-encoded strings. This achieves:
- True immutability (no external dependency)
- Permanent availability (as long as the blockchain exists)
- Demonstrates advanced Solidity techniques

## Why Remix IDE?

Remix is a browser-based IDE requiring no local setup. It integrates directly with MetaMask and provides a straightforward interface for compiling, deploying, and interacting with smart contracts on Sepolia.

## Why Sepolia Testnet?

Sepolia is Ethereum's recommended proof-of-stake testnet. It is widely supported by faucets, explorers (Blockscout), and wallets. Using a testnet means no real money is involved, as required by the subject: "You will never be asked to use real money or your coins for this project."
