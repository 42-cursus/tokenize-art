# Deployment Guide

## Prerequisites
- **MetaMask** (or any EVM wallet) installed as a browser extension
- **Sepolia ETH** for gas fees (get free testnet ETH from a faucet like Alchemy or Infura)
- **Remix IDE** (https://remix.ethereum.org)

## Step 1 — Open Remix & Load the Contract

1. Go to [Remix IDE](https://remix.ethereum.org/).
2. In the **File Explorer** pane, create a new file under `contracts/` named `42Campuses.sol`.
3. Copy the contents of `code/42Campuses.sol` into this file.
4. Make sure the Solidity compiler version matches `^0.8.27`.

## Step 2 — Compile

1. Go to the **Solidity Compiler** tab (second icon).
2. Select compiler version `0.8.27` (or the latest compatible version).
3. Click **Compile 42Campuses.sol**.
4. Verify no errors appear.

## Step 3 — Deploy

1. Go to the **Deploy & Run Transactions** tab (third icon, Ethereum logo).
2. Set **Environment** to `Injected Provider — MetaMask`.
3. MetaMask will prompt you to connect. Select your Sepolia wallet account.
4. Verify the network in MetaMask is set to **Sepolia**.
5. In the **Contract** dropdown, select `Campuses` (not the OpenZeppelin imports).
6. In the **Deploy** section, fill in the `initialOwner` field:
   - Enter your own wallet address (the one that will own the contract and have minting privileges).
7. Click **transact** and confirm the MetaMask transaction.
8. Wait for the transaction to be mined.

## Step 4 — Record the Contract Address

After deployment, the contract address appears in the **Deployed Contracts** section in Remix. Copy it and store it here:

```
Contract Address: <your-contract-address>
Network:          Ethereum Sepolia
Explorer:         https://eth-sepolia.blockscout.com/address/<your-contract-address>
```

## Step 5 — Verify on Explorer (Recommended)

1. On Remix, right-click the `42Campuses.sol` file and select **Flatten** (or use a flattening tool) to get a single-file version.
2. Go to [Blockscout Sepolia](https://eth-sepolia.blockscout.com/).
3. Search for your contract address.
4. Click the **Contract** tab, then **Verify & Publish**.
5. Select **Solidity (Single file)** and paste the flattened source.
6. Set the compiler version to `0.8.27` and license to `MIT`.
7. Submit verification — this allows anyone to read your contract source on-chain.
