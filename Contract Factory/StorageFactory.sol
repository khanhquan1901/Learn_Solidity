// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import "./SimpleStorage.sol";

contract StorageFactory{
    SimpleStorage[] public simpleStorage;

    function createSimpleStorage() public {
        SimpleStorage s  = new SimpleStorage();
        simpleStorage.push(s);
    }

    function sfStore (uint256 _index, uint256 _number) public {
        SimpleStorage selectedSimpleStorage = simpleStorage[_index];
        selectedSimpleStorage.store(_number);
    }

    function getStoreNumber(uint256 _index) public view returns (uint256) {
        SimpleStorage selectedSimpleStorage = simpleStorage[_index];
        uint256 Number = selectedSimpleStorage.getNumber();
        return Number;
    }
}