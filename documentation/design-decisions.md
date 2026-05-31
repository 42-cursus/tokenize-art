# Design Decisions

This document explains the choices made during the development of the TokenizeArt project, as required by the 42 subject.

## Why ERC-721?

The subject specifies we must respect the standard of the chosen blockchain. Since we target Ethereum (Sepolia testnet), **ERC-721** is the official standard for Non-Fungible Tokens. It provides the `ownerOf`, `transferFrom`, and `safeTransferFrom` functions that guarantee interoperability with wallets, marketplaces, and explorers.

## Why ERC721URIStorage Instead of Base ERC721?

The base `ERC721` contract only supports a `_baseURI()` function that applies the same prefix to all tokens. Since each NFT in this project has a unique image and metadata on IPFS, we need per-token URIs. `ERC721URIStorage` extends `ERC721` and provides `_setTokenURI(tokenId, uri)`, allowing us to assign a unique `ipfs://...` link to every minted token.

## Why OpenZeppelin?

OpenZeppelin's contracts are the industry-standard, audited implementations. Using them instead of writing our own ERC-721 from scratch avoids common vulnerabilities (reentrancy, arithmetic overflows, access control bugs) and ensures compliance with the ERC-721 specification.

## Why Ownable (onlyOwner)?

The subject asks us to "think about all aspects of security such as ownership or privileges." By using the `Ownable` pattern with the `onlyOwner` modifier on `safeMint`, we ensure that only the contract deployer can mint new tokens. This prevents unauthorized minting and gives the project owner full control over the token supply.

## Why IPFS for Metadata Storage?

The subject requires the NFT image to be "stored using distributed registry technology." IPFS (InterPlanetary File System) provides content-addressed, decentralized storage. Uploading both the image and `metadata.json` to IPFS ensures the NFT's data is immutable and cannot be altered after minting — a key property of NFTs.

## Why Remix IDE?

Remix is a browser-based IDE that requires no local setup, making it ideal for quick prototyping and deployment on testnets. It integrates directly with MetaMask and provides a straightforward interface for compiling, deploying, and interacting with smart contracts.

## Why Sepolia Testnet?

Sepolia is Ethereum's recommended proof-of-stake testnet. It is widely supported by faucets, explorers (Blockscout), and wallets. Using a testnet means no real money is involved, as required by the subject: "You will never be asked to use real money or your coins for this project."
