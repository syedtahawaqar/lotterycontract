// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {Lottery} from "../src/lottery.sol";

contract LotteryTest is Test {
    Lottery lottery;
    address user = makeAddr("user");

    function setUp() public {
        lottery = new Lottery();
    }

    function testEnterLotteryAddsParticipant() public {
        vm.prank(user);
        lottery.enterLottery();

        assertEq(lottery.getParticipantsCount(), 1);
        assertEq(lottery.participants(0), user);
    }

    function testCannotEnterAfterClose() public {
        lottery.closeLottery();

        vm.expectRevert("Lottery is closed");
        vm.prank(user);
        lottery.enterLottery();
    }
}
