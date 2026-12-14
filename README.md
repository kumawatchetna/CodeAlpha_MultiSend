# CodeAlpha – Multi-Send Smart Contract (Task 2)

A Solidity smart contract that accepts an array of Ethereum addresses and distributes the Ether attached to a transaction equally among them.

## Requirements covered

- Accepts an array of payable Ethereum addresses.
- Uses a `payable` function to receive Ether with the transaction.
- Uses a loop to send an equal share to each recipient.
- Checks each transfer result and reverts the complete transaction if a transfer fails.
- Includes input validation and a simple reentrancy lock.

## Project structure

```text
CodeAlpha_MultiSend/
├── contracts/
│   └── MultiSend.sol
├── README.md
├── LICENSE
└── .gitignore
```

## Technology

- Solidity `^0.8.20`
- Remix IDE
- Ethereum Virtual Machine (EVM)

## Deploy using Remix IDE

1. Open https://remix.ethereum.org/.
2. In File Explorer, create `contracts/MultiSend.sol`.
3. Copy the source code from `contracts/MultiSend.sol` in this project.
4. Open the Solidity Compiler panel.
5. Select compiler `0.8.20` or a compatible 0.8.x version.
6. Click **Compile MultiSend.sol**.
7. Open **Deploy & Run Transactions**.
8. Select **Remix VM** as the environment for local testing.
9. Select `MultiSend` in the contract dropdown.
10. Click **Deploy**.

## Test using Remix VM

Use two or more different recipient addresses from the Remix VM account list. Do not use the deployer's address as a recipient if you want to make balance verification straightforward.

Example test with two recipients:

- Recipient 1: copy the address of Account 2 from the Remix VM account list.
- Recipient 2: copy the address of Account 3 from the Remix VM account list.
- Enter those two addresses in the `recipients` array.
- In the **Value** field, enter `2` and select `ether` as the unit.
- Call `distribute` and confirm the transaction.

Expected result:

- Total Ether sent: 2 ETH
- Recipient 1 receives: 1 ETH
- Recipient 2 receives: 1 ETH

The sender pays the transaction gas fee in addition to the attached 2 ETH. Check the recipient account balances before and after the transaction; the balance increase should be 1 ETH for each recipient, assuming neither recipient performs another transaction.

### Example array format

Replace the example strings with actual account addresses copied from your Remix VM:

```text
[
  "0xRecipientAddressOne",
  "0xRecipientAddressTwo"
]
```

In Remix, enter the array in the function input field using the address values copied from your accounts.

## Additional tests

| Test | Input | Expected result |
|---|---|---|
| Two recipients | 2 ETH, 2 addresses | 1 ETH each |
| Four recipients | 4 ETH, 4 addresses | 1 ETH each |
| Empty recipient list | Empty array | Reverts |
| Zero Ether | 0 ETH | Reverts |
| Uneven division | 1 ETH, 2 addresses | Reverts |
| Zero address included | Array contains `address(0)` | Reverts |
| Transfer rejected | Recipient rejects Ether | Entire transaction reverts |

## Important notes

- `distribute` is payable: Ether is attached using Remix's **Value** field before clicking the function button.
- The amount is divided evenly. This implementation rejects amounts that do not divide exactly by the number of recipients, so no remainder is left in the contract.
- If any recipient transfer fails, Solidity reverts the transaction, including earlier transfers in the same transaction.
- This project is intended for learning and local Remix VM testing. Review and independently test any contract before using it with real funds.
- Remix VM is a local development environment; it does not publish the contract to a public Ethereum network.

## GitHub submission

Create a public GitHub repository named:

`CodeAlpha_MultiSend`

Upload the complete project folder, including the `contracts` folder, README, LICENSE and `.gitignore`.

## Project objective

This project demonstrates payable functions, address arrays, loops, Ether transfers, input validation, and smart contract deployment/testing in Remix IDE.
