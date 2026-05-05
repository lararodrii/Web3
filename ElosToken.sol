// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// OpenZeppelin
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

// Criamos o nosso contrato herdando o ERC20 e o Ownable (Controle de Acesso)
contract ElosToken is ERC20, Ownable {
    
    // O construtor é executado uma única vez quando publicamos o contrato
    constructor() ERC20("Elos Token", "ELOS") Ownable(msg.sender) {
        // Já "imprimimos" 1 milhão de tokens iniciais para o dono do contrato
        // O "10 ** decimals()" é necessário porque a blockchain não entende vírgulas
        _mint(msg.sender, 1000000 * 10 ** decimals());
    }

    // Função para criar mais moedas no futuro, se necessário.
    // O modificador "onlyOwner" garante que só você (o professor) pode fazer isso.
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}