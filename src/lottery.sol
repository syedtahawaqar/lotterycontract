// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Lottery {

    address[] public participants;

    address public winner;

    bool public lotteryClosed;

    // Register a participant
    function enterLottery() public {
        require(!lotteryClosed, "Lottery is closed");

        participants.push(msg.sender);
    }

    // Close registration
    function closeLottery() public {
        lotteryClosed = true;
    }

    // Get total participants
    function getParticipantsCount() public view returns (uint256) {
        return participants.length;
    }
}