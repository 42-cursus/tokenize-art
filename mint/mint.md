# Minting Guide

## Overview

This contract supports two types of mints:

1. **On-chain NFT** (token 0): Fully embedded in the contract. Can only be minted once.
2. **IPFS-backed NFTs** (token 1+): Metadata stored on IPFS via [Pinata](https://app.pinata.cloud/ipfs/files).

```mermaid
flowchart TD
    D[Deployer] --> T{Mint type?}
    T -->|On-chain| M0["mintOnChain(to)"]
    T -->|IPFS| M1["safeMint(to, ipfs://...)"]
    M0 --> T0["Token 0<br>42 Campuses World<br>base64 in contract"]
    M1 --> T1["Token 1+<br>Campus NFTs<br>IPFS metadata"]

    style D fill:#f5f5f5,color:#212121,stroke:#424242
    style T fill:#fffde7,color:#212121,stroke:#f57f17
    style M0 fill:#e8f5e9,color:#212121,stroke:#2e7d32
    style M1 fill:#e3f2fd,color:#212121,stroke:#1565c0
    style T0 fill:#e8f5e9,color:#212121,stroke:#2e7d32
    style T1 fill:#e3f2fd,color:#212121,stroke:#1565c0
```

## Step 1 — Mint IPFS-Backed Campus NFTs

Function: `safeMint(address to, string memory uri)`

1. Upload your campus image to IPFS via [Pinata](https://app.pinata.cloud/ipfs/files) or take the CIDs from the already uploaded sample images in [`sample-uris`](sample-uris.md).
2. Create a `metadata.json` with name, description, image CID, and attributes (artist = `croy`).
3. Upload the metadata JSON to IPFS via Pinata.
4. In Remix, use the `safeMint` function.
5. Set `to` to the recipient address.
6. Set `uri` to `ipfs://<metadata-cid>` (or `ipfs://<metadata-cid>/filename.json`).
7. Click **Transact** and confirm in MetaMask.

Expected result:

- Token ID increments from 1, 2, 3...
- Event `NFTMinted(tokenId, <your-address>, uri)` is emitted.
- `ownerOf(tokenId)` returns your address.
- `tokenURI(tokenId)` returns the IPFS URI you provided.

## Step 2 — Mint the On-Chain World NFT

Function: `mintOnChain(address to)`

1. In Remix, expand the deployed `Campuses` contract.
2. Use the `mintOnChain` function.
3. Set `to` to the recipient address.
4. Click **Transact** and confirm in MetaMask.

Expected result:

- Token ID `0` is minted.
- Event `OnChainNFTMinted(0, <your-address>)` is emitted.
- `ownerOf(0)` returns your address.
- `tokenURI(0)` returns a `data:application/json;base64,...` URI containing the on-chain metadata and image.

## Token ID Map

| Token ID | Type     | Name                | Storage           |
| -------- | -------- | ------------------- | ----------------- |
| 0        | On-chain | 42 Campuses World   | Contract (base64) |
| 1        | IPFS     | 42 Lyon Campus      | IPFS              |
| 2        | IPFS     | 42 Marseille Campus | IPFS              |

---

## Security Note

Both mint functions are protected by `onlyOwner`. Only the contract owner can mint.
