# IPFS Setup & Minting Guide

To mint your TokenizeArt NFT, you must store your image and metadata on a decentralized storage network. We will use IPFS (InterPlanetary File System) via [Pinata](https://app.pinata.cloud/ipfs/files).

## 1. Prepare your Image

1. Ensure your image clearly displays the number **42**.
2. Make sure it adheres to the subject rules (no insulting/inappropriate content).

## 2. Upload Image to IPFS (via Pinata)

[Pinata](https://www.pinata.cloud/) is a popular IPFS pinning service that offers a free tier.

1. Create a free account on Pinata.
2. Go to the [Files dashboard](https://app.pinata.cloud/ipfs/files).
3. Click **Upload -> File**.
4. Upload your NFT image.
5. Once uploaded, copy the **CID** (Content Identifier).
   - Your image URI will be: `ipfs://<YOUR_IMAGE_CID>`

## 3. Create the Metadata JSON

Your smart contract needs a metadata URI to read the NFT's properties.

1. Open the `mint/lyon.json` file as a template.
2. Replace `<Your Title>` and `<your login>` with your specific details.
3. Replace `<CID_OF_YOUR_IMAGE>` with the CID you got from Pinata in step 2.
4. Ensure the artist value is `croy`.

## 4. Upload Metadata to IPFS

1. Go back to Pinata.
2. Click **Upload -> File** and upload your edited `metadata.json`.
3. Copy the **CID** of this JSON file.
   - Your metadata URI will be: `ipfs://<YOUR_METADATA_CID>`

## 5. Minting

When you call the minting function on your deployed smart contract in Remix IDE, pass the metadata URI (`ipfs://<YOUR_METADATA_CID>`) as the argument to bind this metadata to your token.
