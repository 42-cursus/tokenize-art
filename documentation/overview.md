# Project Overview

## What this project is

42Campuses is an ERC-721 NFT collection created for the 42 TokenizeArt subject. It represents the world of 42 school campuses through unique digital tokens.

## What the NFT represents

- **Token 0**: "42 Campuses World" — a global on-chain NFT representing all 42 campuses together.
- **Token 1+**: Individual campus NFTs (Lyon, Marseille, etc.) with metadata stored on IPFS.

## Mandatory part checklist

| Requirement | Status | How it is met |
|-------------|--------|---------------|
| Image includes number 42 | ✅ | All images contain "42" |
| Image stored on distributed registry | ✅ | IPFS via [Pinata](https://app.pinata.cloud/ipfs/files) |
| README.md explaining choices | ✅ | Root README.md |
| Standard respected (ERC-721) | ✅ | OpenZeppelin ERC721 |
| Code in `code/` folder | ✅ | `code/42Campuses.sol` |
| Code commented and readable | ✅ | NatSpec + explicit names |
| Deployment files in second folder | ✅ | `deployment/` |
| Mint on public blockchain | ✅ | Ethereum Sepolia |
| Public address + network in repo | ✅ | `deployment/deployed-address.md` |
| Display NFT | ✅ | `tokenURI` returns valid metadata |
| Confirm owner via `ownerOf` | ✅ | `ownerOf(tokenId)` implemented |
| Clear documentation | ✅ | `documentation/` folder |

## Bonus part

| Bonus | Status | Implementation |
|-------|--------|----------------|
| Beautiful NFT | ✅ | Custom designed PNG for world + campuses |
| NFT Inscriptions (on-chain storage) | ✅ | Token 0 stores both metadata and image fully on-chain as base64 data URI |

The bonus part implements **NFT Inscriptions**: token 0 does not rely on any external storage. Both the PNG image and the JSON metadata are encoded as base64 strings and embedded directly in the smart contract. This makes the token truly immutable and permanent, independent of IPFS availability.
