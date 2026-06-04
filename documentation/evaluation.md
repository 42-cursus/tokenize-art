# Evaluation Documentation

## 1-Minute Pitch

> This is an ERC-721 NFT collection deployed on Ethereum Sepolia. Token 0 is fully on-chain — both the image and metadata are base64-encoded in the contract itself, no external storage needed. Tokens 1+ are campus NFTs with images and metadata pinned to IPFS via Pinata. Everything uses OpenZeppelin audited contracts for security. The contract is verified on Blockscout and all minting is restricted to the owner.

## Network

| Property | Value                                                             |
| -------- | ----------------------------------------------------------------- |
| Network  | Ethereum Sepolia testnet                                          |
| Chain ID | 11155111                                                          |
| Currency | SepoliaETH                                                        |
| Explorer | https://eth-sepolia.blockscout.com                                |
| Faucet   | https://cloud.google.com/application/web3/faucet/ethereum/sepolia |

**Why Sepolia?** The subject allows any blockchain that supports NFTs and cites ERC-721 on Ethereum as an example. I chose Ethereum Sepolia because I already used it for another project, it has excellent documentation, supported faucets and explorers, and it fully supports the ERC-721 standard without needing an extra BEP-721 wrapper.

## Key Design Decisions

### Why ERC-721?

The subject specifies we must respect the standard of the chosen blockchain. ERC-721 is the official Ethereum standard for Non-Fungible Tokens. It provides `ownerOf`, `transferFrom`, and `safeTransferFrom` for interoperability with wallets and explorers.

### Why ERC721URIStorage?

The base `ERC721` contract only supports a global `_baseURI()`. Since each campus NFT has unique metadata on IPFS, we need per-token URIs. `ERC721URIStorage` provides `_setTokenURI(tokenId, uri)`.

### Why OpenZeppelin?

OpenZeppelin's contracts are industry-standard, audited implementations. Using them avoids common vulnerabilities (reentrancy, overflows, access control bugs) and ensures ERC-721 compliance.

### Why Ownable (onlyOwner)?

The subject asks to "think about all aspects of security such as ownership or privileges." By using `onlyOwner` on both `safeMint` and `mintOnChain`, only the deployer can mint. This prevents unauthorized minting.

### Why IPFS for campus NFTs?

The subject requires the NFT image to be "stored using distributed registry technology." IPFS provides content-addressed, decentralized storage. We use [Pinata](https://app.pinata.cloud/ipfs/files) for reliable pinning.

### Why on-chain for Token 0?

This implements the bonus "NFT Inscriptions" requirement. Token 0 stores both its image and metadata directly in the smart contract as base64-encoded strings. This achieves true immutability (no external dependency), permanent availability (as long as the blockchain exists), and demonstrates advanced Solidity techniques.

### Why Remix IDE?

Remix is a browser-based IDE requiring no local setup. It integrates directly with MetaMask and provides a straightforward interface for compiling, deploying, and interacting with smart contracts on Sepolia.

## Security & Ownership

### Access Control

The contract uses OpenZeppelin's `Ownable` to restrict minting functions to the owner:

- **Who is the owner?** The address passed as `initialOwner` during deployment.
- **Transfer ownership?** The owner can call `transferOwnership(newOwner)`.
- **Lost owner key?** Ownership is permanently locked — no one will be able to mint new tokens. This is an intentional trade-off: security over recoverability.

### Reentrancy Protection

`safeMint` and `mintOnChain` use OpenZeppelin's `_safeMint`, which follows checks-effects-interactions and guards against reentrancy from malicious receiver contracts.

### Metadata Integrity

- The `tokenURI` for IPFS tokens is set once during minting and cannot be changed.
- The `tokenURI` for the on-chain token is generated deterministically from an immutable pure function.
- The `image` field for IPFS tokens points to IPFS (content-addressed). As long as at least one IPFS node pins the data, the image cannot be altered.

### On-Chain Token Immutability

Token 0 is the most secure NFT in the collection:

- The PNG image is embedded as a base64 string in the contract bytecode.
- The metadata JSON is built on-the-fly by a `pure` function.
- There is no external storage dependency. Even if IPFS disappears, token 0 remains fully functional and displayable.

### Risk Mitigations

| Risk                           | Mitigation                                                                       |
| ------------------------------ | -------------------------------------------------------------------------------- |
| Owner minting unlimited tokens | Subject does not require a supply cap; `currentTokenId()` provides transparency. |
| IPFS data going offline        | Use Pinata pinning service to keep data pinned. Token 0 is immune to this.       |
| Front-running on mint          | Not applicable — only owner can mint.                                            |
| Contract not verified          | Always verify source on Blockscout Sepolia after deployment.                     |
