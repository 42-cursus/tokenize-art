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

```mermaid
flowchart TD
    D[Deployer] --> M0[mintOnChain(to)]
    D --> M1[safeMint(to, ipfs://...)]
    D --> M2[safeMint(to, ipfs://...)]
    M0 --> T0[Token 0<br/>On-chain]
    M1 --> T1[Token 1<br/>Lyon]
    M2 --> T2[Token 2<br/>Marseille]

    style D fill:#f5f5f5,color:#212121,stroke:#424242
    style M0 fill:#e8f5e9,color:#212121,stroke:#2e7d32
    style M1 fill:#e3f2fd,color:#212121,stroke:#1565c0
    style M2 fill:#e3f2fd,color:#212121,stroke:#1565c0
    style T0 fill:#e8f5e9,color:#212121,stroke:#2e7d32
    style T1 fill:#e3f2fd,color:#212121,stroke:#1565c0
    style T2 fill:#e3f2fd,color:#212121,stroke:#1565c0
```

## Verification Flow

```mermaid
flowchart TD
    A[Anyone] --> O0[ownerOf(0)]
    A --> U0[tokenURI(0)]
    A --> O1[ownerOf(1)]
    A --> U1[tokenURI(1)]
    O0 --> R0[Deployer address]
    U0 --> R1[data:application/json;base64,...]
    O1 --> R2[Deployer address]
    U1 --> R3[ipfs://<cid>]

    style A fill:#f5f5f5,color:#212121,stroke:#424242
    style O0 fill:#e8f5e9,color:#212121,stroke:#2e7d32
    style O1 fill:#e8f5e9,color:#212121,stroke:#2e7d32
    style U0 fill:#e3f2fd,color:#212121,stroke:#1565c0
    style U1 fill:#e3f2fd,color:#212121,stroke:#1565c0
    style R0 fill:#e8f5e9,color:#212121,stroke:#2e7d32
    style R2 fill:#e8f5e9,color:#212121,stroke:#2e7d32
    style R1 fill:#e3f2fd,color:#212121,stroke:#1565c0
    style R3 fill:#e3f2fd,color:#212121,stroke:#1565c0
```
