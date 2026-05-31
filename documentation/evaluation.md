# Evaluation Guide

This document describes the exact steps to demonstrate the TokenizeArt project during peer evaluation.

## 1. Verify the Contract on Explorer

Open the deployed contract on Blockscout (or Etherscan):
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

## 3. Demonstrate an NFT Exists

1. Call **ownerOf** with a known minted token ID (e.g., `0`):
   - ✅ Expected: The recipient's address is returned. Proves the token was minted and has an owner.
2. Call **tokenURI** with the same token ID (e.g., `0`):
   - ✅ Expected: An `ipfs://...` string is returned.
3. Open that IPFS URI in a browser (paste `ipfs://<CID>` into a gateway like `https://ipfs.io/ipfs/<CID>`):
   - ✅ Expected: The `metadata.json` content appears, containing the artist login, the image URI, and the number 42.

## 4. Demonstrate the NFT Image

1. Take the `image` field from the `metadata.json`.
2. Open it in a browser via an IPFS gateway.
3. ✅ Expected: The image is displayed and clearly contains the number **42**.

## 5. Verify the Metadata Requirements

Check the `metadata.json` (either on IPFS or in `mint/metadata.json`):
- ✅ The `name` field includes `"42"` and a title.
- ✅ The `attributes` include an `"Artist"` trait whose `value` is the student's login.

## 6. Check Repository Structure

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

## 7. Code Review Checklist

- ✅ The contract uses **OpenZeppelin** libraries (not written from scratch).
- ✅ The contract inherits **ERC721** or **ERC721URIStorage**.
- ✅ The contract uses **Ownable** for access control.
- ✅ The code includes **NatSpec** comments (`/// @notice`, `/// @param`, etc.).
- ✅ Variable and function names are readable and explicit.
