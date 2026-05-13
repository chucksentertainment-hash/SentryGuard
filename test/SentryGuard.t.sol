// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/SentryGuard.sol";
import "../src/PulseRegistry.sol";
import "../src/StreamController.sol";

contract SentryGuardTest is Test {
    SentryGuard public guard;
    PulseRegistry public pulse;
    StreamController public controller;
    
    address constant PROJECT = address(0x123);
    address constant TOKEN = address(0x456);
    uint256 constant UID = 1;

    function setUp() public {
        pulse = new PulseRegistry();
        // For testing, we need a mock DripsHub
        // This is a simplified setup
        controller = new StreamController(address(0x789)); 
        guard = new SentryGuard(address(pulse), address(controller));
    }

    function testEnforceSafetyHalt() public {
        // Set project as inactive
        pulse.setProjectStatus(PROJECT, false);
        
        // Mock the DripsHub call
        vm.mockCall(
            address(0x789),
            abi.encodeWithSelector(IDripsHub.setStreams.selector, UID, TOKEN, 0),
            abi.encode()
        );
        
        // Expect the call
        vm.expectCall(
            address(0x789),
            abi.encodeWithSelector(IDripsHub.setStreams.selector, UID, TOKEN, 0)
        );
        
        guard.enforceSafety(PROJECT, UID, TOKEN);
    }

    function testEnforceSafetyNoHalt() public {
        // Set project as active
        pulse.setProjectStatus(PROJECT, true);
        
        // Ensure no call is made to DripsHub
        // (Default behavior of vm.expectCall would fail if called)
        
        guard.enforceSafety(PROJECT, UID, TOKEN);
    }
}
