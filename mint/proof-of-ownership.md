# Proof of Ownership

After minting, verify ownership and metadata with these exact calls.

## Token 0 — On-Chain World NFT

### `ownerOf(0)`

```
Input: 0
Expected Output: <your-wallet-address>
```

This proves you own the on-chain world NFT.

### `tokenURI(0)`

```
Input: 0
Expected Output: data:application/json;base64,<base64-encoded-json>
```

This returns the fully on-chain metadata. Decode the base64 string to see:

```json
{
  "name": "42 Campuses World",
  "description": "A unique on-chain NFT representing the world of 42 campuses.",
  "image": "data:image/png;base64,<base64-encoded-png>",
  "attributes": [
    { "trait_type": "Storage", "value": "On-Chain" },
    { "trait_type": "Artist", "value": "croy" }
  ]
}
```

## Token 1 — Lyon Campus NFT

### `ownerOf(1)`

```
Input: 1
Expected Output: <your-wallet-address>
```

### `tokenURI(1)`

```
Input: 1
Expected Output: ipfs://<lyon-metadata-cid>
```

This returns the IPFS URI pointing to the Lyon campus metadata.

## Token 2 — Marseille Campus NFT

### `ownerOf(2)`

```
Input: 2
Expected Output: <your-wallet-address>
```

### `tokenURI(2)`

```
Input: 2
Expected Output: ipfs://<marseille-metadata-cid>
```

## Verification Summary

| Token ID | ownerOf      | tokenURI Type | Meaning              |
| -------- | ------------ | ------------- | -------------------- |
| 0        | your address | data URI      | On-chain world NFT   |
| 1        | your address | ipfs://       | Lyon campus NFT      |
| 2        | your address | ipfs://       | Marseille campus NFT |
