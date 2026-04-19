// SPDX-License-identifier: MIT

pragma solidity 0.8.28;

contract Calculadora {

    // Variables
    uint256 public resultado;
    address admin;

    // Events
    event Addition(uint256 firstNumber_, uint256 secondNumber_, uint256 resultado_);
    event Substraction(uint256 firstNumber_, uint256 secondNumber_, uint256 resultado_);
    event Multiplier(uint256 firstNumber_, uint256 secondNumber_, uint256 resultado_);
    event Division(uint256 firstNumber_, uint256 secondNumber_, uint256 resultado_);


    //Preguntar por qué hay que usar una function para una comprobación de un modificador como una internal view.
    // Modifier
    modifier onlyAdmin() {
        //require(msg.sender == admin, "Not allowed");
        _onlyAdmin();
        _;
    }

    constructor(uint256 firstResultado_, address admin_){
        resultado = firstResultado_;
        admin = admin_;

    }

   

    // Functions

    //En el proyecto de test al compilar me salía un warning del modifier y para arreglarlo la comprobación del modifier 
    //hay que hacerla en una function aparte y llamarla desde el modifier.
    function _onlyAdmin() internal view {
        require(msg.sender == admin, "Not allowed");
    }

    // 1. Addition
    function addition(uint256 firstNumber_, uint256 secondNumber_) external returns(uint256 resultado_) {
        resultado_ = firstNumber_ +  secondNumber_;
        resultado = resultado_;

        emit Addition(firstNumber_, secondNumber_, resultado_);
    }
    // 2. Substraction
    function substraction(uint256 firstNumber_, uint256 secondNumber_) external returns(uint256 resultado_) {
        resultado_ = firstNumber_ - secondNumber_;
        resultado = resultado_;

        emit Substraction(firstNumber_, secondNumber_, resultado_);
    }
    // 3. Multiplier
    function multiplier(uint256 firstNumber_, uint256 secondNumber_) external returns(uint256 resultado_) {
        resultado_ = firstNumber_ * secondNumber_;
        resultado = resultado_;

        emit Multiplier(firstNumber_, secondNumber_, resultado_);
    }
    // 4. Division
    function division(uint256 firstNumber_, uint256 secondNumber_) external onlyAdmin returns (uint256 resultado_) {
        if(secondNumber_ == 0) return 0;
        resultado_ = firstNumber_ / secondNumber_;
        resultado = resultado_;

        emit Division(firstNumber_, secondNumber_, resultado_);
    }
}
