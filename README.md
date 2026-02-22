
# Rebase Token

[![Ethereum](https://img.shields.io/badge/Ethereum-Mainnet-blue)](https://ethereum.org/)
[![Solidity](https://img.shields.io/badge/Solidity-%5E0.8.20-green)](https://docs.soliditylang.org/en/v0.8.20/)

## Description

Rebase Token (`RBT`) is an ERC20-compliant smart contract built using OpenZeppelin, Solidity, and Foundry. It is designed for extensibility, security, and ease of integration into Ethereum-based DeFi protocols. The contract provides a robust foundation for projects requiring a standard ERC20 token, with the flexibility to add rebase or other advanced tokenomics features.

## Table of Contents

- [Rebase Token](#rebase-token)
  - [Description](#description)
  - [Table of Contents](#table-of-contents)
  - [Features](#features)
  - [Architecture](#architecture)
  - [Getting Started](#getting-started)
    - [Prerequisites](#prerequisites)
    - [Installation](#installation)
  - [Development](#development)
  - [Testing](#testing)
  - [Contributing](#contributing)
  - [License](#license)

## Features

- ERC20 standard compliance
- Built with OpenZeppelin contracts
- Designed for extensibility (e.g., rebase logic)
- Secure and gas-efficient
- Fully tested with Foundry

## Architecture

The following diagram illustrates the high-level architecture of the Rebase Token contract:

```mermaid
classDiagram
	ERC20 <|-- RebaseToken
	class ERC20 {
		+balanceOf(address)
		+transfer(address, uint256)
		+approve(address, uint256)
		+transferFrom(address, address, uint256)
		+totalSupply()
	}
	class RebaseToken {
		+constructor(initialSupply)
		+_mint(address, uint256)
	}
```

## Getting Started

### Prerequisites
- [Foundry](https://book.getfoundry.sh/)
- [Node.js](https://nodejs.org/) (for dependency management)
- [Git](https://git-scm.com/)

### Installation
1. Clone the repository:
   ```sh
   git clone <repo-url>
   cd Rebase-Token
   ```
2. Install dependencies:
   ```sh
   forge install
   ```

## Development

- Main contract: `src/RebaseToken.sol`
- Uses OpenZeppelin's ERC20 implementation
- All contracts are written in Solidity ^0.8.20

## Testing

Run the test suite using Foundry:
```sh
forge test
```

Test files are located in the `test/` directory.

## Contributing

1. Fork the repository
2. Create a new branch (`git checkout -b feature/your-feature`)
3. Commit your changes
4. Push to the branch (`git push origin feature/your-feature`)
5. Open a pull request

Please ensure your code follows the project's style and passes all tests.

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.
