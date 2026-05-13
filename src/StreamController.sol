// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IDripsHub {
    function setStreams(uint256 userId, address token, uint32 newRate) external;
}

contract StreamController {
    IDripsHub public dripsHub;

    constructor(address _dripsHub) {
        dripsHub = IDripsHub(_dripsHub);
    }
}
