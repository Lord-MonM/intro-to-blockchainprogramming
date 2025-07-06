// SPDX-License-Identifier: GPL-3.0

pragma solidity >=0.8.2 <0.9.0;

contract Syntaxes{

    uint256 number = 100.0; 
    address myaddress;
    bool value;

    uint number_one = 100.0;
    string number_two = "2";




    function store(uint256 num1, uint256 num2) public {
        //number = num;
        number = num1 % num2;
        // number = num1 + num2;
        // number = num1 - num2;
        // number = num1 * num2;
        // number = num1 / num2;
    }

    /**
     * @dev Return value 
     * @return value of 'number'
     */
    function retrieve() public pure  returns (bool){
        return 2==2;
    }

    function compare(uint256 val1, uint256 val2) 
        external pure returns (bool)
    {
        return val1 <= val2 || val2 >= 20;
        // return val1 <= val2 && val2 >= 20;
        // return val1 <= val2;
        // return val1 >= val2;
        // return val1 != val2;
        // return val1 == val2;
    }

    
    // function retrieve() public view returns (uint256){
    //     return number;
    // }
}