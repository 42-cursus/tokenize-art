# Security Considerations

## Ownership & Access Control

The contract uses OpenZeppelin's `Ownable` contract to restrict the `safeMint` function to the owner:

- **Who is the owner?** The address passed as `initialOwner` during deployment.
- **How to transfer ownership?** The owner can call `transferOwnership(newOwner)` to give minting privileges to another address.
- **What if the owner key is lost?** Ownership is permanently locked — no one will be able to mint new tokens. This is an intentional trade-off: security over recoverability.

## Reentrancy Protection

The `safeMint` function uses the **checks-effects-interactions** pattern internally via OpenZeppelin's `_safeMint`, which includes reentrancy guards against malicious receiver contracts.

## Metadata Integrity

- The `tokenURI` is set once during minting and cannot be changed afterward. This ensures the NFT's metadata (image, name, attributes) remains immutable for the lifetime of the token.
- The `image` field in the metadata points to IPFS, which is content-addressed. As long as at least one IPFS node pins the data, the image cannot be altered or lost.

## Potential Risks & Mitigations

| Risk | Mitigation |
|------|-----------|
| Owner minting unlimited tokens | Subject does not require a supply cap; `currentTokenId()` provides transparency. A cap can be added in a future iteration. |
| IPFS data going offline | Use a pinning service (e.g., Pinata) to keep the metadata and image permanently pinned. Consider using Filecoin or Arweave for additional redundancy. |
| Front-running on mint | Not applicable here since only the owner can mint. For public mints, a commit-reveal scheme would be needed. |
| Contract not verified on explorer | Always verify the source code on Blockscout/Etherscan after deployment. |
