pragma solidity ^0.8.21;

contract HelloWorld {
    string public yourName;

    constructor() {
        yourName = "Abdelaaziz Sabri";
    }

    function setName(string memory nm) public {
        yourName = nm;
    }
}
