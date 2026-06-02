# Security Considerations

## Ownership & Access Control

The contract uses OpenZeppelin's `Ownable` contract to restrict minting functions to the owner:

- **Who is the owner?** The address passed as `initialOwner` during deployment.
- **How to transfer ownership?** The owner can call `transferOwnership(newOwner)`.
- **What if the owner key is lost?** Ownership is permanently locked — no one will be able to mint new tokens. This is an intentional trade-off: security over recoverability.

## Reentrancy Protection

The `safeMint` and `mintOnChain` functions use OpenZeppelin's `_safeMint`, which follows **checks-effects-interactions** and guards against reentrancy from malicious receiver contracts.

## Metadata Integrity

- The `tokenURI` for IPFS tokens is set once during minting and cannot be changed afterward.
- The `tokenURI` for the on-chain token is generated deterministically from immutable pure functions — it will never change.
- The `image` field for IPFS tokens points to IPFS, which is content-addressed. As long as at least one IPFS node pins the data, the image cannot be altered.

## On-Chain Token Immutability

Token 0 is the most secure NFT in the collection:
- The image (PNG) is embedded as a base64 string in the contract bytecode.
- The metadata JSON is built on-the-fly by a `pure` function.
- There is no external storage dependency. Even if IPFS disappears, token 0 remains fully functional and displayable.

## Potential Risks & Mitigations

| Risk | Mitigation |
|------|-----------|
| Owner minting unlimited tokens | Subject does not require a supply cap; `currentTokenId()` provides transparency. |
| IPFS data going offline | Use a pinning service ([Pinata](https://app.pinata.cloud/ipfs/files)) to keep data pinned. Token 0 is immune to this. |
| Front-running on mint | Not applicable — only owner can mint. |
| Contract not verified on explorer | Always verify source on Blockscout Sepolia after deployment. |
