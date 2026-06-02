# Deployment Guide

## Prerequisites

- **MetaMask** (or any EVM wallet) installed as a browser extension
- **Sepolia ETH** for gas fees (get free testnet ETH from a faucet like [Alchemy Sepolia Faucet](https://sepoliafaucet.com) or [Infura Faucet](https://www.infura.io/faucet/sepolia))
- **Remix IDE** (https://remix.ethereum.org)

## Step 1 — Open Remix & Load the Contract

1. Go to [Remix IDE](https://remix.ethereum.org/).
2. In the **File Explorer** pane, create a new file named `42Campuses.sol`.
3. Copy the contents of `code/42Campuses.sol` into this file.
4. Make sure the Solidity compiler version matches `^0.8.27`.

## Step 2 — Compile

1. Go to the **Solidity Compiler** tab (second icon).
2. Select compiler version `0.8.27` or keep the default if it matches.
3. Enable the **optimizer** (runs: 200) for better gas efficiency.
4. Click **Compile 42Campuses.sol**.
5. Verify no errors appear.

## Step 3 — Deploy

1. Go to the **Deploy & Run Transactions** tab (third icon).
2. Set **Environment** to `Injected Provider — MetaMask` or use the `Remix VM`.
3. MetaMask will prompt you to connect. Select your Sepolia wallet account.
4. Verify the network in MetaMask is set to **Sepolia** (Chain ID 11155111).
5. In the **Contract** dropdown, select `Campuses` (not the OpenZeppelin imports).
6. In the **Deploy** section, fill in the `initialOwner` field:
   - Enter your own wallet address (the one that will own the contract and have minting privileges).
7. Click **Deploy** and confirm the MetaMask transaction.
8. Wait for the transaction to be mined.

## Step 4 — Go to the mint section now

Your contract is now deployed! You can interact with it directly from Remix or via the explorer.
