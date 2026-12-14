// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title MultiSend
 * @dev Distributes the Ether sent with a transaction equally among
 *      a list of recipient addresses.
 */
contract MultiSend {
    // Simple reentrancy lock for the distribution function.
    bool private distributing;

    /**
     * @notice Send an equal share of the attached Ether to each recipient.
     * @param recipients Array of payable Ethereum addresses.
     *
     * Requirements:
     * - The recipient list must not be empty.
     * - Every recipient must be a valid, non-zero address.
     * - The contract itself cannot be a recipient.
     * - The attached Ether must be greater than zero.
     * - The amount must divide evenly among recipients.
     * - Every Ether transfer must succeed.
     *
     * If any transfer fails, the entire transaction reverts.
     */
    function distribute(address payable[] calldata recipients) external payable {
        require(!distributing, "MultiSend: distribution in progress");
        require(recipients.length > 0, "MultiSend: no recipients");
        require(msg.value > 0, "MultiSend: send some Ether");
        require(msg.value % recipients.length == 0, "MultiSend: amount must divide evenly");

        uint256 amountPerRecipient = msg.value / recipients.length;

        for (uint256 i = 0; i < recipients.length; i++) {
            address payable recipient = recipients[i];

            require(recipient != address(0), "MultiSend: zero address");
            require(recipient != payable(address(this)), "MultiSend: contract cannot be recipient");

            distributing = true;
            (bool success, ) = recipient.call{value: amountPerRecipient}("");
            require(success, "MultiSend: Ether transfer failed");
            distributing = false;
        }
    }
}
