// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PulseRegistry {
    mapping(address => bool) public projects;

    function isProjectActive(address _project) external view returns (bool) {
        return projects[_project];
    }

    function setProjectStatus(address _project, bool _status) external {
        projects[_project] = _status;
    }
}
