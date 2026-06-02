# IPFS & Storage

## Where image and metadata are stored

### Token 0 — On-Chain
- **Image**: Embedded in contract as base64-encoded PNG string
- **Metadata**: Built dynamically by `_onchainTokenURI()` as base64-encoded JSON
- **No external storage dependency**

### Token 1+ — IPFS
- **Image**: Uploaded to IPFS via [Pinata](https://app.pinata.cloud/ipfs/files)
- **Metadata**: JSON file uploaded to IPFS via Pinata
- **URI format**: `ipfs://<metadata-cid>`

## Example URI format

IPFS native:
```
ipfs://QmbWqxBEKC3P8tqsKc98xmWNzrzDtRLMiMPL8wBuTGsMnR
```

Pinata gateway (for browsers without IPFS support):
```
https://gateway.pinata.cloud/ipfs/QmbWqxBEKC3P8tqsKc98xmWNzrzDtRLMiMPL8wBuTGsMnR
```

Or access directly via [Pinata Files](https://app.pinata.cloud/ipfs/files).

## Difference between image CID and metadata CID

- **Image CID**: Identifies the raw PNG file. Used inside the `image` field of the metadata JSON.
- **Metadata CID**: Identifies the JSON file. Used as the `tokenURI` in the smart contract.

Example flow:
```
1. Upload 42-lyon.png → get IMAGE_CID
2. Create lyon.json with "image": "ipfs://IMAGE_CID"
3. Upload lyon.json → get METADATA_CID
4. Call safeMint(to, "ipfs://METADATA_CID")
```

## Why IPFS?

IPFS provides content-addressed, decentralized storage. As long as at least one node pins the data, it remains accessible. Using [Pinata](https://app.pinata.cloud/ipfs/files) ensures the data is actively pinned and available via HTTP gateways.
