Steps:
1. Upload image(s) to IPFS.
2. Create JSON metadata with your login and “42” in the name.
3. Upload JSON to IPFS.
4. Call safeMint in Remix:
  to = <your address>
  uri = "ipfs://<metadataCID>/lyon.json"
5. Check ownerOf(0) and tokenURI(0)
