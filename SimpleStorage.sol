// SPDX-License-Identifier: MIT
pragma solidity ^0.8.36;

contract SimpleStorage {
    // State variables
    uint256 public favoriteNumber;

    // Struct definition
    struct Person {
        uint256 favoriteNumber;
        string name;
    }

    // Array of structs
    Person[] public listOfPeople;

    // Function to store a favorite number
    function store(uint256 _favoriteNumber) public {
        favoriteNumber = _favoriteNumber;
    }

    // Function to retrieve the favorite number
    function retrieve() public view returns (uint256) {
        return favoriteNumber;
    }

    // Function to add a person
    function addPerson(string memory _name, uint256 _favoriteNumber) public {
        listOfPeople.push(Person(_favoriteNumber, _name));
    }
}

