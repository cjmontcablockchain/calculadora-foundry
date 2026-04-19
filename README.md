# 🧮 Calculadora - Foundry Smart Contract

Mi primer proyecto serio con **Foundry**, implementando una calculadora on-chain con control de acceso y testing avanzado en Solidity.

## 📋 Descripción

Calculadora es un smart contract que implementa las cuatro operaciones matemáticas básicas (suma, resta, multiplicación y división) con las siguientes características:

- **Control de acceso**: La división solo puede ser ejecutada por el administrador
- **Gestión de estado**: Almacena el último resultado calculado
- **Eventos**: Emite eventos para cada operación
- **Protección contra overflow**: Aprovecha las protecciones nativas de Solidity 0.8+
- **División por cero**: Manejo seguro retornando 0

## 🎯 Características Principales

### Operaciones Matemáticas

- ✅ **Suma (addition)**: Suma dos números uint256
- ✅ **Resta (substraction)**: Resta dos números uint256
- ✅ **Multiplicación (multiplier)**: Multiplica dos números uint256
- ✅ **División (division)**: Divide dos números uint256 (solo admin)

### Seguridad

- 🔒 **onlyAdmin modifier**: Restricción de acceso para división
- 🔒 **Overflow protection**: Solidity 0.8.28 revierte automáticamente en overflow
- 🔒 **División por cero**: Retorna 0 en lugar de revertir
- 🔒 **Patrón de modifier optimizado**: Lógica extraída a función interna para reducir tamaño de código

## 🛠️ Tecnologías Utilizadas

- **Solidity** 0.8.28
- **Foundry** - Framework de desarrollo y testing
- **Forge** - Compilación y testing
- **Foundry Cheatcodes** - Testing avanzado (vm.prank, vm.expectRevert)

## 📦 Instalación

### Prerequisitos

```bash
# Instalar Foundry
curl -L https://foundry.paradigm.xyz | bash
foundryup
```

### Clonar e instalar

```bash
# Clonar el repositorio
git clone https://github.com/cjmontcablockchain/calculadora-foundry.git
cd calculadora-foundry

# Instalar dependencias
forge install
```

## 🚀 Uso

### Compilar el contrato

```bash
forge build
```

### Ejecutar tests

```bash
# Todos los tests
forge test

# Tests con output detallado
forge test -vvv

# Test específico
forge test --match-test testAddition

# Tests con gas report
forge test --gas-report
```

### Ejecutar tests con cobertura

```bash
forge coverage
```

## 📊 Estructura del Proyecto

```
calculadora-foundry/
├── src/
│   └── Calculadora.sol       # Contrato principal
├── test/
│   └── CalculadoraTest.t.sol # Suite de tests en Solidity
├── foundry.toml              # Configuración de Foundry
└── README.md
```

## 🧪 Testing

El proyecto incluye una suite completa de **11 tests** que cubren:

### Tests Unitarios
- ✅ Verificación del resultado inicial
- ✅ Operación de suma
- ✅ Operación de resta
- ✅ Operación de multiplicación
- ✅ División correcta por admin
- ✅ División por cero (debe retornar 0)

### Tests de Seguridad
- ✅ Overflow en multiplicación (debe revertir)
- ✅ División por usuario no autorizado (debe revertir)
- ✅ División con usuario por defecto (debe revertir)
- ✅ Control de acceso en división

### Tests Avanzados
- ✅ **Fuzzing test**: Prueba la división con inputs aleatorios

### Ejecutar tests

```bash
forge test
```

**Resultado esperado: 11/11 tests passing** ✅

## 🔐 Funciones del Contrato

### Constructor

```solidity
constructor(uint256 firstResultado_, address admin_)
```

Inicializa el contrato con un resultado inicial y la dirección del administrador.

### Funciones Públicas

```solidity
// Suma dos números
function addition(uint256 firstNumber_, uint256 secondNumber_) 
    external returns(uint256 resultado_)

// Resta dos números
function substraction(uint256 firstNumber_, uint256 secondNumber_) 
    external returns(uint256 resultado_)

// Multiplica dos números
function multiplier(uint256 firstNumber_, uint256 secondNumber_) 
    external returns(uint256 resultado_)

// Divide dos números (solo admin)
function division(uint256 firstNumber_, uint256 secondNumber_) 
    external onlyAdmin returns(uint256 resultado_)
```

### Variables de Estado

```solidity
uint256 public resultado;  // Almacena el último resultado
address admin;             // Dirección del administrador
```

## 📝 Eventos

```solidity
event Addition(uint256 firstNumber_, uint256 secondNumber_, uint256 resultado_);
event Substraction(uint256 firstNumber_, uint256 secondNumber_, uint256 resultado_);
event Multiplier(uint256 firstNumber_, uint256 secondNumber_, uint256 resultado_);
event Division(uint256 firstNumber_, uint256 secondNumber_, uint256 resultado_);
```

## 🎓 Aprendizajes del Proyecto

Este proyecto me permitió aprender:

### Foundry Framework
- ✅ Setup de proyecto con `forge init`
- ✅ Compilación ultra-rápida con `forge build`
- ✅ Testing en Solidity (vs JavaScript/Hardhat)
- ✅ Foundry cheatcodes (`vm.prank`, `vm.expectRevert`, `vm.addr`)
- ✅ Fuzzing nativo para testing con inputs aleatorios

### Testing Avanzado
- ✅ **setUp()**: Función que se ejecuta antes de cada test
- ✅ **vm.prank()**: Impersonar diferentes wallets
- ✅ **vm.expectRevert()**: Verificar que una transacción revierta
- ✅ **vm.addr()**: Generar direcciones de prueba
- ✅ **Fuzzing**: Testing con inputs aleatorios generados por Foundry

### Patrones de Solidity
- ✅ Modifier pattern optimizado (función interna para reducir código)
- ✅ Eventos para tracking de operaciones
- ✅ Control de acceso con modifiers
- ✅ Manejo seguro de división por cero

## 🔍 Ejemplos de Uso

### Ejecutar una suma

```solidity
calculadora.addition(5, 10);  // Retorna 15
```

### Ejecutar división (como admin)

```solidity
calculadora.division(10, 2);  // Retorna 5 (solo si msg.sender == admin)
```

### Intentar división sin ser admin

```solidity
calculadora.division(10, 2);  // Revierte con "Not allowed"
```

## 🌟 Diferencias Foundry vs Hardhat

| Característica | Foundry | Hardhat (proyecto anterior) |
|---------------|---------|---------------------------|
| **Lenguaje de tests** | Solidity | JavaScript |
| **Velocidad** | ⚡ Ultra rápida (~550ms) | Moderada (~14s) |
| **Setup** | `forge init` | npm install + config |
| **Fuzzing** | ✅ Nativo | ❌ Requiere plugins |
| **Gas reports** | ✅ Integrado | Requiere plugin |
| **Cheatcodes** | ✅ vm.prank, vm.expectRevert | Requiere helpers |

## 👨‍💻 Autor

**Carlos J. Montero**

- GitHub: [@cjmontcablockchain](https://github.com/cjmontcablockchain)
- LinkedIn: [Carlos J. Montero Cabrera](https://www.linkedin.com/in/carlos-j-montero-cabrera-blockchain-web3)

## 📄 Licencia

Este proyecto está bajo la Licencia MIT.

## 🙏 Agradecimientos

- **Blockchain Accelerator** por la formación en Foundry
- **@JoseCruz** por la excelente mentoría
- Foundry team por crear esta herramienta increíble

---

**Nota**: Este es un proyecto educativo del máster de Blockchain Development con Blockchain Accelerator.