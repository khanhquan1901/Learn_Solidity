// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract SimpleStorage{
    //uint, int, bool, string, bytes, address

    //uint & int (Số nguyên)

    uint number; //0 to 2^256 - 1

    bool isTrue; //False

    string thisIsString = "Hello World!";

    bytes thisIsBytes = "3ea2f1d0abf3fc66cf29eebb70cbd4e7fe762ef8a09bcc06c8edf641230afec0";
    // ham bam se chuyen tu "Hello World!" sang "3ea2f1d0abf3fc66cf29eebb70cbd4e7fe762ef8a09bcc06c8edf641230afec0"

    bytes1 thisIsBytes1 = "a"; 
    // so 1 o sau bytes la de gioi han chi 1 ky tu

    address thisIsAddress = 0x9FC3da866e7DF3a1c57adE1a97c9f00a70f010c8;
    // dung de luu dia chi 

    function setNumber (uint256 newNumber) public{
        number = newNumber;
    }

    function getNumber1() view public returns (uint256){
        return number;
    }

    function getNumber(uint x1, uint x2) pure  public returns (uint256){
        return x1 * x2;
    }
    
}