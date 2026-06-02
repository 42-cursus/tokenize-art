# TokenizeArt (42 Web3)

![42 School](https://img.shields.io/badge/School%20project-000000?style=for-the-badge&logo=42&logoColor=white)
![Web3](https://img.shields.io/badge/Web3-F7931A?style=for-the-badge&logo=web3dotjs&logoColor=white)
![Ethereum](https://img.shields.io/badge/Ethereum-3C3C3D?style=for-the-badge&logo=ethereum&logoColor=white)
![ERC721](https://img.shields.io/badge/ERC721-376F4F?style=for-the-badge&logo=ethereum&logoColor=white)

![Solidity](https://img.shields.io/badge/Solidity-363636?style=for-the-badge&logo=solidity&logoColor=white)
![OpenZeppelin](https://img.shields.io/badge/OpenZeppelin-4E5EE4?style=for-the-badge&logo=openzeppelin&logoColor=white)

> 42 School project: Create, deploy, and mint your own custom Non-Fungible Token (NFT) on the blockchain.

## Overview

This repository contains my implementation of the 42 "TokenizeArt" project. The goal is to deploy an ERC-721 compliant smart contract and mint a unique NFT. The NFT must include the number 42 and the image must be stored using a distributed registry like IPFS.

The collection represents the world of 42 campuses:
- **Token 0**: "42 Campuses World" — a fully on-chain global NFT (bonus for on-chain inscription)
- **Token 1+**: Individual campus NFTs (Lyon, Marseille, ...) with metadata on IPFS

The artist name is `croy` (my 42 login) as required by the subject.

The subject requirements can be found in `subject.txt` (also originally available as `tokenizart.en.subject.pdf`).

**Project deliverables (per subject):**
- Smart contract code in `code/`
- Deployment instructions in `deployment/`
- Minting files in `mint/`
- Project documentation in `documentation/`

## Tech Stack

| Component        | Technology             |
| ---------------- | ---------------------- |
| **Language**     | Solidity               |
| **Libraries**    | OpenZeppelin Contracts |
| **Standard**     | ERC-721                |
| **Target chain** | Ethereum Sepolia       |
| **Storage**      | IPFS (via [Pinata](https://app.pinata.cloud/ipfs/files)) |
| **Bonus**        | On-chain inscription (Token 0) |

## Structure

```
.
├── code/                          Smart contract source code
├── deployment/                    Deployment guide (Remix, Sepolia)
├── documentation/                 Design decisions, security, evaluation, IPFS guide
├── mint/                          Metadata templates, minting steps, proof of ownership
```

## Requirements

- A blockchain development environment (Remix IDE recommended)
- An EVM-compatible wallet (e.g., MetaMask)
- Testnet tokens (Sepolia ETH)
- Basic understanding of Solidity and Smart Contracts

## Getting Started

1. **Setup Wallet:** Ensure you have an EVM wallet connected to the Sepolia Testnet. Get testnet tokens from a Sepolia faucet.
2. **Store Image & Metadata:** Upload your NFT image (incorporating the number '42') and metadata to IPFS via [Pinata](https://app.pinata.cloud/ipfs/files).
3. **Compile Contract:** Review the smart contract inside the `code/` directory. Compile it using Remix IDE.
4. **Deploy:** Follow the steps in `deployment/` to deploy the contract to Sepolia.
5. **Mint:** Follow the steps in `mint/` to mint your tokens:
   - Call `mintOnChain(address)` to mint the on-chain world NFT (Token 0)
   - Call `safeMint(address, string uri)` to mint IPFS-backed campus NFTs (Token 1+)

## Documentation

- [Overview](documentation/overview.md) — Mandatory checklist and bonus status.
- [Design Decisions](documentation/design-decisions.md) — Why ERC-721, OpenZeppelin, IPFS, Remix, etc.
- [Architecture Overview](documentation/architecture.md) — Smart contract structure, on-chain vs IPFS tokens.
- [Metadata Specification](documentation/metadata.md) — Name format, artist, traits, JSON examples.
- [IPFS & Storage](documentation/ipfs.md) — How image and metadata are stored, URI formats.
- [IPFS Setup Guide](documentation/ipfs-setup.md) — Step-by-step to upload image & metadata to IPFS via [Pinata](https://app.pinata.cloud/ipfs/files).
- [Security Considerations](documentation/security.md) — Ownership, access control, and risk mitigations.
- [Evaluation Guide](documentation/evaluation.md) — Walkthrough for peer-evaluation.
- [Defense Notes](documentation/defense-notes.md) — 1-minute explanation and exact demo order.

## Deployed Contracts (testnet)

- **Network:** Ethereum Sepolia testnet

- **TokenizeArt Contract**
  - Address: `TBD`
  - Explorer: *[TBD]*
  - Owner / Minted Token ID: `TBD`

## License

This project is part of the 42 School curriculum.
