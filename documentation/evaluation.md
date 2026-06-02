# Evaluation Guide

This document describes the exact steps to demonstrate the TokenizeArt project during peer evaluation.

## 1. Verify the Contract on Explorer

Open the deployed contract on Blockscout Sepolia:
- Check that the **contract source code is verified** (the Solidity code should be visible).
- Confirm the contract name is `Campuses`, the compiler version is `^0.8.27`, and the license is `MIT`.

## 2. Demonstrate Ownership & Access Control

In Remix IDE, with the contract loaded:

1. Connect Remix to MetaMask using **Injected Provider** on the Sepolia network.
2. Expand the deployed `Campuses` contract in the **Deployed Contracts** section.
3. Click **owner** (from `Ownable`):
   - ✅ Expected: The deployer's address is returned. This proves the contract has an owner.
4. Click **supportsInterface** with interface ID `0x80ac58cd` (ERC-721):
   - ✅ Expected: `true`. This proves the contract implements the ERC-721 standard.

## 3. Demonstrate Token 0 (On-Chain Bonus NFT)

1. Call **ownerOf** with token ID `0`:
   - ✅ Expected: The recipient's address is returned. Proves the token was minted.
2. Call **tokenURI** with token ID `0`:
   - ✅ Expected: A `data:application/json;base64,...` string is returned.
3. Decode the base64 string (paste into any base64 decoder or browser console):
   - ✅ Expected: JSON containing `"name":"42 Campuses World"`, an embedded `data:image/png;base64,...` image, and attributes with `"Artist":"croy"`.
4. This demonstrates the **bonus** — fully on-chain inscription with no IPFS dependency.

## 4. Demonstrate Token 1+ (IPFS Campus NFTs)

1. Call **ownerOf** with token ID `1`:
   - ✅ Expected: The recipient's address is returned.
2. Call **tokenURI** with token ID `1`:
   - ✅ Expected: An `ipfs://...` string is returned.
3. Open that IPFS URI in a browser via a gateway (e.g., `https://gateway.pinata.cloud/ipfs/<CID>` or via [Pinata Files](https://app.pinata.cloud/ipfs/files)):
   - ✅ Expected: The `lyon.json` content appears, containing the artist login, the image URI, and the number 42.

## 5. Demonstrate the NFT Image

1. Take the `image` field from the metadata.
2. Open it in a browser via an IPFS gateway or decode the base64 data URI for token 0.
3. ✅ Expected: The image is displayed and clearly contains the number **42**.

## 6. Verify the Metadata Requirements

Check the metadata:
- ✅ The `name` field includes `"42"` and a title.
- ✅ The `attributes` include an `"Artist"` trait whose `value` is `croy`.

## 7. Check Repository Structure

Run the following in the root of the repository:

```
ls -la
```

Expected structure (as defined by the subject):

```
.
├── README.md
├── code/
├── deployment/
├── mint/
├── documentation/
├── subject.txt
└── tokenizart.en.subject.pdf
```

## 8. Code Review Checklist

- ✅ The contract uses **OpenZeppelin** libraries (not written from scratch).
- ✅ The contract inherits **ERC721** and **ERC721URIStorage**.
- ✅ The contract uses **Ownable** for access control.
- ✅ The code includes **NatSpec** comments (`/// @title`, `/// @notice`, etc.).
- ✅ Variable and function names are readable and explicit.
- ✅ The contract includes a **bonus** on-chain NFT implementation.
