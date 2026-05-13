// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "./PulseRegistry.sol";
import "./StreamController.sol";

contract SentryGuard {
    PulseRegistry public pulse;
    StreamController public controller;

    constructor(address _pulse, address _controller) {
        pulse = PulseRegistry(_pulse);
        controller = StreamController(_controller);
    }

    /**
     * @notice Enforces safety by checking project health and halting streams if inactive.
     * @param _project The address of the project to check.
     * @param _uid The user ID in the Drips ecosystem.
     * @param _token The token address of the stream.
     */
    function enforceSafety(address _project, uint256 _uid, address _token) external {
        if (!pulse.isProjectActive(_project)) {
            // Halt the stream immediately to save DAO funds
            controller.dripsHub().setStreams(_uid, _token, 0);
        }
    }
}
