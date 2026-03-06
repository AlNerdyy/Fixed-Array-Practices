// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract FavoriteNumbers {

    // Fixed-size array of length 3
    uint[3] public favoriteNumbers;

    // Function to update a number at a given index
    function setNumber(uint index, uint value) public {
        require(index < 3, "Index out of bounds");
        favoriteNumbers[index] = value;
    }

    // Function to get the number at a given index
    function getNumber(uint index) public view returns (uint) {
        require(index < 3, "Index out of bounds");
        return favoriteNumbers[index];
    }
}