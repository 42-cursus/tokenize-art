# tokenize-art

> Create, deploy and mint a custom ERC-721 NFT.

42 school project (cursus).

## Overview

This repository contains my implementation of the 42 "TokenizeArt" project. The goal is to deploy an ERC-721 compliant smart contract and mint a unique NFT. The NFT must include the number 42 and the image must be stored using a distributed registry like IPFS.

The collection represents the world of 42 campuses:

- **Token 0**: "42 Campuses World" — a fully on-chain global NFT (bonus for on-chain inscription)
- **Token 1+**: Individual campus NFTs (Lyon, Marseille, ...) with metadata on IPFS

The artist name is `croy` (my 42 login) as required by the subject.

**Project deliverables (per subject):**

- Smart contract code in `code/`
- Deployment instructions in `deployment/`
- Minting files in `mint/`
- Project documentation in `documentation/`

### Tech Stack

| Component        | Technology                                               |
| ---------------- | -------------------------------------------------------- |
| **Language**     | Solidity                                                 |
| **Libraries**    | OpenZeppelin Contracts                                   |
| **Standard**     | ERC-721                                                  |
| **Target chain** | Ethereum Sepolia (testnet)                               |
| **Storage**      | IPFS (via [Pinata](https://app.pinata.cloud/ipfs/files)) |
| **Bonus**        | On-chain inscription (Token 0)                           |

**Why Sepolia?** The subject allows any blockchain that supports NFTs and cites ERC-721 on Ethereum as an example. I chose Ethereum Sepolia because I already used it for another project, it has excellent documentation, supported faucets and explorers, and it fully supports the ERC-721 standard without needing an extra BEP-721 wrapper.

## Structure

```
.
├── code/                          Smart contract source code
├── deployment/                    Deployment guide (Remix, Sepolia)
├── documentation/                 Architecture, evaluation guide
└── mint/                          Metadata templates, minting steps, proof of ownership
```

## Build / Setup

### Requirements

- A blockchain development environment (Remix IDE recommended)
- An EVM-compatible wallet (e.g., MetaMask)
- Testnet tokens (Sepolia ETH)
- Basic understanding of Solidity and Smart Contracts

## Usage

1. **Setup Wallet:** Ensure you have an EVM wallet connected to the Sepolia Testnet. Get testnet tokens from a Sepolia faucet.
2. **Store Image & Metadata:** Upload your NFT image (incorporating the number '42') and metadata to IPFS via [Pinata](https://app.pinata.cloud/ipfs/files).
3. **Compile Contract:** Review the smart contract inside the `code/` directory. Compile it using Remix IDE.
4. **Deploy:** Follow the steps in `deployment/` to deploy the contract to Sepolia.
5. **Mint:** Follow the steps in `mint/` to mint your tokens:
   - Call `mintOnChain(address)` to mint the on-chain world NFT (Token 0)
   - Call `safeMint(address, string uri)` to mint IPFS-backed campus NFTs (Token 1+)

## Documentation

- [Architecture](documentation/architecture.md) — Contract design, metadata format, IPFS storage flow.
- [Evaluation Guide](documentation/evaluation.md) — Design decisions, security, network info, exact demo steps.

## Deployed Contracts (testnet)

- **Network:** Ethereum Sepolia testnet (Chain ID 11155111)
- **TokenizeArt Contract**
  - Address: `0x0bB511ed00719F0Cd965da33C8fD99ebbcC5404c`
  - Explorer: [Blockscout Sepolia](https://eth-sepolia.blockscout.com/address/0x0bB511ed00719F0Cd965da33C8fD99ebbcC5404c)
  - Owner / Minted Token IDs: 0 (on-chain world), 1 (Lyon), 2 (Marseille)

## License

This project is part of the 42 School curriculum.
