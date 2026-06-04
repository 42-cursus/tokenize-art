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

```mermaid
flowchart LR
    subgraph OnChain [On-Chain]
        T0[Token 0<br>42 Campuses World] --> IMG[Base64 PNG]
        T0 --> JSON[Base64 JSON metadata]
    end

    subgraph IPFS [IPFS via Pinata]
        T1[Token 1+<br>Campus NFTs] --> CID1[Image CID]
        T1 --> CID2[Metadata CID]
    end

    Contract[42Campuses.sol] --> OnChain
    Contract --> IPFS

    style OnChain fill:#e8f5e9,color:#212121,stroke:#2e7d32
    style IPFS fill:#e3f2fd,color:#212121,stroke:#1565c0
    style Contract fill:#fffde7,color:#212121,stroke:#f57f17
    style T0 fill:#e8f5e9,color:#212121,stroke:#2e7d32
    style IMG fill:#e8f5e9,color:#212121,stroke:#2e7d32
    style JSON fill:#e8f5e9,color:#212121,stroke:#2e7d32
    style T1 fill:#e3f2fd,color:#212121,stroke:#1565c0
    style CID1 fill:#e3f2fd,color:#212121,stroke:#1565c0
    style CID2 fill:#e3f2fd,color:#212121,stroke:#1565c0
```

## Metadata Format

### Name Format

All NFT names follow this pattern:

- Token 0: `42 Campuses World`
- Token 1+: `42 <City> Campus`

Examples:

- `42 Lyon Campus`
- `42 Marseille Campus`

### Artist

The artist field is always my 42 login: `croy`.

### Traits (Attributes)

| Trait Type | Token 0     | Token 1+               |
| ---------- | ----------- | ---------------------- |
| Storage    | On-Chain    | IPFS                   |
| Artist     | croy        | croy                   |
| Campus     | N/A (World) | Lyon / Marseille / ... |

### Example JSON — Token 0 (On-Chain)

Generated entirely inside the contract by `_onchainTokenURI()`:

```json
{
  "name": "42 Campuses World",
  "description": "A unique on-chain NFT representing the world of 42 campuses.",
  "image": "data:image/png;base64,<embedded-base64-png>",
  "attributes": [
    { "trait_type": "Artist", "value": "croy" },
    { "trait_type": "Storage", "value": "On-Chain" }
  ]
}
```

The contract returns this as a base64-encoded data URI:

```xml
data:application/json;base64,<base64-encoded-json>
```

Encoding the image and metadata as base64 strings allows them to be embedded directly in the smart contract bytecode. This eliminates any dependency on external storage systems, achieving **true on-chain inscription** as required by the bonus criteria.

### Example JSON — Token 1+ (IPFS)

Stored on IPFS and referenced by `tokenURI`:

```json
{
  "name": "42 Lyon Campus",
  "description": "An NFT representing the 42 Lyon campus.",
  "image": "ipfs://bafybeidjupqiq3asi57zxtjbzopyrxi2aingk5hrdlht4x463o63h77afe",
  "attributes": [
    { "trait_type": "Artist", "value": "croy" },
    { "trait_type": "Campus", "value": "Lyon" }
  ]
}
```

The contract stores the metadata URI:

```xml
ipfs://<metadata-cid>
```

## IPFS Storage Flow

### Where image and metadata are stored

**Token 0 — On-Chain**

- Image: Embedded in contract as base64-encoded PNG string
- Metadata: Built dynamically by `_onchainTokenURI()` as base64-encoded JSON
- No external storage dependency

**Token 1+ — IPFS**

- Image: Uploaded to IPFS via [Pinata](https://app.pinata.cloud/ipfs/files)
- Metadata: JSON file uploaded to IPFS via Pinata
- URI format: `ipfs://<metadata-cid>`

### Difference between image CID and metadata CID

- **Image CID**: Identifies the raw PNG file. Used inside the `image` field of the metadata JSON.
- **Metadata CID**: Identifies the JSON file. Used as the `tokenURI` in the smart contract.

Example flow:

```
1. Upload 42-lyon.png → get IMAGE_CID = bafybeidjupqiq3asi57zxtjbzopyrxi2aingk5hrdlht4x463o63h77afe
2. Create lyon.json with "image": "ipfs://<IMAGE_CID>"
3. Upload lyon.json → get METADATA_CID = bafkreiftiog32p4v2y4w5ujzvji3ntlhypgr2gvbuh4qvlul554kuqo7hu
4. Call safeMint(to, "ipfs://<METADATA_CID>")
```

### Example URIs

| Campus    | Image CID                                                     | Metadata CID                                                  |
| --------- | ------------------------------------------------------------- | ------------------------------------------------------------- |
| Lyon      | `bafybeidjupqiq3asi57zxtjbzopyrxi2aingk5hrdlht4x463o63h77afe` | `bafkreiftiog32p4v2y4w5ujzvji3ntlhypgr2gvbuh4qvlul554kuqo7hu` |
| Marseille | `bafybeictdh35stsifhwfosylpsnbosj5zx6kkxn7c65limyz2gqxe3oz4q` | `bafkreid3krv65okjaisy3ruudvsdlrs2dk6xxmi4rfsbj5kilavvhimfja` |

### Why IPFS?

IPFS provides content-addressed, decentralized storage. As long as at least one node pins the data, it remains accessible. Using [Pinata](https://app.pinata.cloud/ipfs/files) ensures the data is actively pinned and available via HTTP gateways. If your browser does not support `ipfs://` protocol, use Pinata's public gateway: `https://gateway.pinata.cloud/ipfs/<CID>`.

## Minting Flow

```mermaid
flowchart TD
    D[Deployer] --> M0["mintOnChain(to)"]
    D --> M1["safeMint(to, ipfs://...)"]
    D --> M2["safeMint(to, ipfs://...)"]
    M0 --> T0["Token 0<br>On-chain"]
    M1 --> T1["Token 1<br>Lyon"]
    M2 --> T2["Token 2<br>Marseille"]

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
    A[Anyone] --> O0["ownerOf(0)"]
    A --> U0["tokenURI(0)"]
    A --> O1["ownerOf(1)"]
    A --> U1["tokenURI(1)"]
    O0 --> R0["Deployer address"]
    U0 --> R1["data:application/json;base64,..."]
    O1 --> R2["Deployer address"]
    U1 --> R3["ipfs://<cid>"]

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
