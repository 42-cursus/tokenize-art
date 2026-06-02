# Metadata Specification

## Name Format

All NFT names follow this pattern:
- Token 0: `42 Campuses World`
- Token 1+: `42 <City> Campus`

Examples:
- `42 Lyon Campus`
- `42 Marseille Campus`

## Artist

The artist field is always the student's 42 login:
```
croy
```

## Traits (Attributes)

Every NFT includes these attributes:

| Trait Type | Value for Token 0 | Value for Token 1+ |
|------------|-------------------|--------------------|
| Storage | On-Chain | IPFS |
| Artist | croy | croy |
| Campus | N/A (World) | Lyon / Marseille / ... |

## Example JSON — Token 0 (On-Chain)

This JSON is generated entirely inside the contract by `_onchainTokenURI()`:

```json
{
  "name": "42 Campuses World",
  "description": "A unique on-chain NFT representing the world of 42 campuses.",
  "image": "data:image/png;base64,<embedded-base64-png>",
  "attributes": [
    { "trait_type": "Storage", "value": "On-Chain" },
    { "trait_type": "Artist", "value": "croy" }
  ]
}
```

The contract returns this as a base64-encoded data URI:
```
data:application/json;base64,<base64-encoded-json>
```

## Example JSON — Token 1+ (IPFS)

This JSON is stored on IPFS and referenced by `tokenURI`:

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
```
ipfs://<metadata-cid>
```

## Why base64 for on-chain?

Encoding the image and metadata as base64 strings allows them to be embedded directly in the smart contract bytecode. This eliminates any dependency on external storage systems, achieving true on-chain inscription as required by the bonus criteria.
