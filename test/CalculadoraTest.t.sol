// SPDX-License-identifier: MIT

pragma solidity 0.8.28;

import {Calculadora} from "../src/Calculadora.sol";
import {Test} from "forge-std/Test.sol";

contract CalculadoraTest is Test {

    Calculadora calculadora;
    uint256 firstResultado = 100;
    address public admin = vm.addr(1); /** vm.addr(1) está creando una dirección random a través del parámetro que le estamos pasando */
    address public randomUser = vm.addr(2);
    
    function setUp() public {
        calculadora = new Calculadora(firstResultado,admin);
    }

    // Unit testing
    function testCheckFirstResultado() public view {
        uint256 firstResultado_ = calculadora.resultado();
        assert(firstResultado_ == firstResultado);
    }
    function testAddition() public {
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 5;

        uint256  resultado_ = calculadora.addition(firstNumber_, secondNumber_);
        assert(resultado_ ==firstNumber_ + secondNumber_);
    }

    function testSubstraction() public {
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 5;
        uint256 resultado_ = calculadora.substraction(firstNumber_, secondNumber_);
        assert(resultado_ == firstNumber_ - secondNumber_);
    }

    function testMultiplier() public {
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 5;
        uint256 resultado_ = calculadora.multiplier(firstNumber_, secondNumber_);
        assert(resultado_ == firstNumber_ * secondNumber_);
    }
    
    function testCanNotMultiplyLargeNumbers() public {
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 57987986956875857469498498491491919191999151023032063106516561651065066520399;

        vm.expectRevert(); //Esperamos que el rest revierta, y si revierte el test ha pasado correctamente.
        calculadora.multiplier(firstNumber_, secondNumber_);

    }
    
    function testIfNotAdminCallsDivisionReverts() public {
        vm.startPrank(randomUser); //Para impersonar una cartera

        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 2;   
        vm.expectRevert(); //Estamos esperando que revierta.     
        calculadora.division(firstNumber_, secondNumber_);

        vm.stopPrank();
    }

    function testIfNotAdminCallsDivisionCorrectly() public { //Ahora no debería revertir.
        vm.startPrank(admin); //Para impersonar una cartera

        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 2;           
        calculadora.division(firstNumber_, secondNumber_);

        vm.stopPrank();
    }

    function testDefaultCallsDivisionCorrectly() public { //Foundry tiene una cartera por defecto para ejecutar
     
        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 2;         
        vm.expectRevert();          
        calculadora.division(firstNumber_, secondNumber_);
     
    }

    function testDefaultExecutesCorrectly() public {
        vm.startPrank(admin);

        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 2;                 
        uint256 result_ = calculadora.division(firstNumber_, secondNumber_);
        assert(result_ == firstNumber_ / secondNumber_);

        vm.stopPrank();     
    }

    function testCannotDivideByZero() public { 
        vm.startPrank(admin);

        uint256 firstNumber_ = 5;
        uint256 secondNumber_ = 0;    

        vm.expectRevert();
        calculadora.division(firstNumber_, secondNumber_);        

        vm.stopPrank();     
    }

    //unit testing = given inputs
    //Fuzzing testing = random inputs
    function testFuzzingDivision(uint256 firstNumber_, uint256 secondNumber_) public {

        vm.startPrank(admin);
        
        calculadora.division(firstNumber_, secondNumber_);

        vm.stopPrank();
        
    }


}