// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Clinic {

    // Define a struct for a client, which includes a name and a boolean value indicating if the client exists.
    struct Client {
        string name;
        bool exists;
    }

    // Declare a mapping that maps addresses to clients. This mapping will store all the clients in the clinic.
    mapping (address => Client) public clients;

    // Declare an array to store all the client addresses. This array will be used to iterate over all the clients.
    address[] public clientAddresses;

    // Define a function to search for a client based on their name.
    // The function takes a string parameter `_name`, which is the name of the client to search for.
    // The function is a view function, which means it does not modify the state of the contract.
    // The function returns a boolean value indicating if the client was found or not.
    function searchClient(string memory _name) public view returns (bool) {
        // Loop over all the client addresses in the `clientAddresses` array.
        for (uint i = 0; i < clientAddresses.length; i++) {
            // Get the address of the current client.
            address addr = clientAddresses[i];
            // Check if the current client exists and has the name we are looking for.
            if (clients[addr].exists && keccak256(bytes(clients[addr].name)) == keccak256(bytes(_name))) {
                // If the client is found, return `true`.
                return true;
            }
        }
        // If the client is not found, return `false`.
        return false;
    }

    // Define a function to add or update a client.
    // The function takes a string parameter `_name`, which is the name of the client to add or update.
    function addOrUpdateClient(string memory _name) public {
        // Check if the client already exists by checking if their `exists` field is `true`.
        if (clients[msg.sender].exists) {
            // If the client exists, update their name to the new value.
            clients[msg.sender].name = _name;
        } else {
            // If the client does not exist, create a new `Client` struct and add it to the `clients` mapping.
            clients[msg.sender] = Client(_name, true);
            // Add the client's address to the `clientAddresses` array.
            clientAddresses.push(msg.sender);
        }
    }

}
