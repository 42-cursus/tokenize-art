# Defense Notes

## 1-minute explanation for the evaluator

> "This project is 42Campuses, an ERC-721 NFT collection on Ethereum Sepolia. The mandatory part uses OpenZeppelin's ERC-721, with images and metadata stored on IPFS via Pinata. The bonus part is an on-chain inscription: token 0 stores both its PNG image and JSON metadata entirely inside the smart contract as base64 strings, so it has zero external dependencies."

## Exact demo order in Remix

1. **Show the contract source** in `code/42Campuses.sol`
   - Point out OpenZeppelin imports
   - Point out `onlyOwner` on mint functions
   - Point out `_onchainTokenURI()` for the bonus

2. **Show the deployed contract** on Sepolia explorer
   - Verify source is published

3. **Mint token 0** (on-chain)
   - Call `mintOnChain(your-address)`
   - Show `ownerOf(0)` returns your address
   - Show `tokenURI(0)` returns `data:application/json;base64,...`
   - Copy the data URI, decode base64 → show the JSON contains the image data URI
   - Explain: this is the bonus — fully on-chain, no IPFS needed

4. **Mint token 1** (IPFS)
   - Call `safeMint(your-address, "ipfs://<lyon-cid>")`
   - Show `ownerOf(1)` returns your address
   - Show `tokenURI(1)` returns `ipfs://...`
   - Open the IPFS link in a browser to display the Lyon NFT

5. **Show the repository structure**
   ```
   ls -la
   ```
   - Confirm `code/`, `deployment/`, `mint/`, `documentation/` exist

6. **Show documentation**
   - Open `documentation/overview.md` → mandatory checklist
   - Open `documentation/defense-notes.md` → this file

## Key talking points

- **Security**: `onlyOwner` prevents unauthorized minting. Ownership is clear via `ownerOf`.
- **Standard**: `supportsInterface(0x80ac58cd)` returns `true` for ERC-721.
- **Immutability**: Token 0 is forever on-chain. Tokens 1+ point to immutable IPFS CIDs.
- **Artist**: All metadata attributes list `"croy"` as the artist, per subject requirement.
- **Name**: All names include "42" as required.

## Expected evaluator questions

| Question | Answer |
|----------|--------|
| How do you confirm ownership? | `ownerOf(tokenId)` |
| How is the image stored? | Token 0: base64 in contract. Token 1+: IPFS via [Pinata](https://app.pinata.cloud/ipfs/files). |
| Can anyone mint? | No, only the contract owner (`onlyOwner`). |
| Can tokenURI change? | No, set once at mint time. |
| What if IPFS goes down? | Pinata pins it. Token 0 doesn't need IPFS at all. |
