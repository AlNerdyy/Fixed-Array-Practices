// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Scores {

    // Dynamic array
    uint[] public scores;

    // Add a new score to the array
    function addScore(uint value) public {
        scores.push(value);
    }

    // Remove the last score
    function removeLast() public {
        require(scores.length > 0, "No scores to remove");
        scores.pop();
    }

    // Get a score by index
    function getScore(uint index) public view returns (uint) {
        require(index < scores.length, "Index out of bounds");
        return scores[index];
    }

    // Get total number of scores
    function getTotalScores() public view returns (uint) {
        return scores.length;
    }
}