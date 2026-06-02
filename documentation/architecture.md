# Architecture

## Smart Contract

- **File**: `code/42Campuses.sol`
- **Language**: Solidity ^0.8.27
- **Inheritance**: `ERC721`, `ERC721URIStorage`, `Ownable`

### Key design points

- **Token 0 (On-Chain)**: Minted via `mintOnChain()`. Once minted, `_onChainMinted` flag prevents a second mint. `tokenURI(0)` calls `_onchainTokenURI()` which builds a base64-encoded JSON object containing:
  - Name: "42 Campuses World"
  - Description
  - Image: base64-encoded PNG (data URI)
  - Attributes: Storage = "On-Chain", Artist = "croy"

- **Token 1+ (IPFS)**: Minted via `safeMint(to, uri)`. `_nextTokenId` starts at 1 and auto-increments. `tokenURI(id)` for `id >= 1` delegates to `ERC721URIStorage` which returns the stored IPFS URI.

- **Access Control**: Both mint functions use `onlyOwner`. The owner is set via constructor `initialOwner`.

## Off-Chain Storage

- **IPFS**: Campus images and metadata JSON files are pinned to IPFS via [Pinata](https://app.pinata.cloud/ipfs/files).
- **Content Addressing**: IPFS CIDs guarantee immutability. If the content changes, the CID changes, breaking the link — this is a feature, not a bug.

## Minting Flow

```
Deployer
   │
   ├───► mintOnChain(to) ───► Token 0 (on-chain)
   │
   ├───► safeMint(to, ipfs://...) ───► Token 1 (Lyon)
   │
   └───► safeMint(to, ipfs://...) ───► Token 2 (Marseille)
```

## Verification Flow

```
Anyone
   │
   ├───► ownerOf(0) ───► deployer address
   │
   ├───► tokenURI(0) ───► data:application/json;base64,...
   │
   ├───► ownerOf(1) ───► deployer address
   │
   └───► tokenURI(1) ───► ipfs://<cid>
```
