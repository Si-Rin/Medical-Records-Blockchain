# Medical Records Management Using Blockchain

A decentralized medical patient-record management prototype built with Solidity, Ethereum, MetaMask, and IPFS (Pinata), combining blockchain-based record management with decentralized document storage.

## Overview

This project explores the use of blockchain technology in healthcare to provide a decentralized approach to managing patient records and medical documents.

The application allows users to register patients, associate medical documents with their records, and store document references on the Ethereum blockchain. Actual files are uploaded to IPFS through Pinata, while patient information and document identifiers are managed by a Solidity smart contract.

By combining blockchain and decentralized storage, the project demonstrates how these technologies can be integrated into a simple medical record management application.

## Features

- **Patient registration:** Register patients with their personal information, including first name, last name, phone number, and email address.
- **Smart contract integration:** Manage patient records through a Solidity smart contract deployed on an Ethereum-compatible environment.
- **Blockchain storage:** Store patient information and associated IPFS document identifiers on the blockchain.
- **MetaMask integration:** Connect an Ethereum wallet and authorize blockchain transactions.
- **IPFS document storage:** Upload medical documents, including images and PDF files, through Pinata.
- **Document association:** Associate uploaded documents with their corresponding patient records using IPFS Content Identifiers (CIDs).
- **Patient record retrieval:** Retrieve registered patient information from the smart contract.
- **Document tracking:** Display the number of documents associated with each patient.

## Architecture

The application consists of three main components:

### 1. Smart Contract Layer

Implemented in Solidity, the `MedicalRecords` smart contract handles:

- Patient record creation.
- Patient identification through incremental IDs.
- Storage of patient information.
- Association of IPFS document CIDs with patient records.
- Retrieval of patient records and document counts.

### 2. Frontend Layer

The web interface is built using:

- HTML for application structure.
- CSS for styling.
- JavaScript for application logic.
- Ethers.js v6 for Ethereum blockchain interaction.

The frontend connects to MetaMask, communicates with the deployed smart contract, and handles patient registration and document uploads.

### 3. Decentralized Storage Layer

Pinata provides access to IPFS for storing uploaded medical documents.

Instead of storing entire files directly on the blockchain, the application stores their corresponding IPFS CIDs in patient records.

This separates document storage from blockchain-based record management.

## Project Structure

```text
Medical-Records-Blockchain/
│
├── README.md
├── .gitignore
│
├── contracts/
│   └── MedicalRecords.sol
│
├── frontend/
│   ├── index.html
│   ├── style.css
│   └── config.js
```

## Technologies

| Technology | Purpose |
|---|---|
| Solidity | Smart contract development |
| Ethereum | Blockchain infrastructure |
| Remix IDE | Smart contract development and deployment |
| Remix VM | Local blockchain testing environment |
| MetaMask | Wallet connection and transaction authorization |
| Ethers.js v6 | JavaScript library for Ethereum interaction |
| IPFS | Decentralized file storage |
| Pinata | IPFS file uploading and gateway access |
| HTML5 / CSS3 / JavaScript | Frontend development |

## Installation and Setup

### 1. Clone the repository

```bash
git clone https://github.com/Si-Rin/Medical-Records-Blockchain.git
cd Medical-Records-Blockchain
```

### 2. Deploy the smart contract

1. Open [Remix IDE](https://remix.ethereum.org/).
2. Import `contracts/MedicalRecords.sol`.
3. Compile the contract using a compatible Solidity compiler version.
4. Select **Remix VM** as the deployment environment.
5. Deploy the `MedicalRecords` contract.
6. Copy the deployed contract address and ABI.

### 3. Configure the frontend

Configure the following values in `config.js` file inside `frontend/`:

- Smart contract address.
- Smart contract ABI.
- Ethereum chain ID.
- Pinata authentication configuration.
- IPFS gateway URL.

### 4. Configure MetaMask

1. Install the [MetaMask browser extension](https://metamask.io/).
2. Connect MetaMask to the appropriate Ethereum network.
3. For local testing, configure it to use the corresponding development network if required.
4. Import or connect an account funded with test ETH when using a local test environment.

### 5. Run the frontend

Open `frontend/index.html` through a local web server.

```bash
cd frontend
python -m http.server 8000
```

Then open:

```text
http://localhost:8000
```

or:

```bash
npx serve
```

Then open:

```text
http://localhost:3000
```

## Application Workflow

1. **Connect wallet:** Connect MetaMask to the application.
2. **Register patient:** Enter the patient's information and submit the registration transaction.
3. **Upload documents:** Select medical documents to upload through Pinata.
4. **Store document references:** Associate the returned IPFS CIDs with the corresponding patient record through the smart contract.

## Blockchain Concepts Demonstrated

| Concept | Description |
|---|---|
| Smart contracts | Automate patient-record management through Solidity functions. |
| Decentralization | Use an Ethereum-compatible blockchain for record management. |
| Wallet authentication | Use MetaMask to authorize blockchain transactions. |
| Transaction execution | Submit patient registration and document-association operations. |
| IPFS | Store files in a decentralized content-addressed storage system. |
| Content Identifier (CID) | Identify and reference uploaded files on IPFS. |
| Hybrid architecture | Combine blockchain-based metadata management with decentralized file storage. |