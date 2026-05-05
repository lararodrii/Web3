// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/Ownable.sol";

contract GovernancaTutoria is Ownable {
    
    struct Proposta {
        string descricao;
        uint256 contagemVotos;
    }

    Proposta[] public propostas;
    mapping(address => bool) public jaVotou;

    constructor() Ownable(msg.sender) {}

    // Apenas o professor pode criar uma nova pauta de votação
    function criarProposta(string memory _descricao) external onlyOwner {
        propostas.push(Proposta({
            descricao: _descricao,
            contagemVotos: 0
        }));
    }

    // Alunos podem votar pelo ID da proposta (0, 1, 2...)
    function votar(uint256 _idProposta) external {
        require(!jaVotou[msg.sender], "Voce ja votou!");
        require(_idProposta < propostas.length, "Proposta nao existe");

        jaVotou[msg.sender] = true;
        propostas[_idProposta].contagemVotos += 1;
    }

    // Consulta os votos de uma proposta
    function verVotos(uint256 _idProposta) external view returns (uint256) {
        return propostas[_idProposta].contagemVotos;
    }
}