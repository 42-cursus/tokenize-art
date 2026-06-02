# Sample IPFS URIs

These are example metadata URIs for the campus NFTs. Upload your own images and metadata to [Pinata](https://app.pinata.cloud/ipfs/files) and replace the CIDs below.

## 42 Lyon Campus

Metadata JSON:
```
ipfs://bafybeidjupqiq3asi57zxtjbzopyrxi2aingk5hrdlht4x463o63h77afe
```

The metadata file (`lyon.json`) contains:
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

## 42 Marseille Campus

Metadata JSON:
```
ipfs://<YOUR_MARSEILLE_METADATA_CID>
```

Example structure:
```json
{
  "name": "42 Marseille Campus",
  "description": "An NFT representing the 42 Marseille campus.",
  "image": "ipfs://<YOUR_MARSEILLE_IMAGE_CID>",
  "attributes": [
    { "trait_type": "Artist", "value": "croy" },
    { "trait_type": "Campus", "value": "Marseille" }
  ]
}
```

## Pinata Gateway

If your browser does not support `ipfs://` protocol, use Pinata's public gateway:
```
https://gateway.pinata.cloud/ipfs/<CID>
```

Or access directly via [Pinata Files](https://app.pinata.cloud/ipfs/files).
