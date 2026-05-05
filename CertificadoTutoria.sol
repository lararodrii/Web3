// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Importamos as bibliotecas de NFT
import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract CertificadoTutoria is ERC721, Ownable {
    uint256 private _nextTokenId; // Um contador para o número de série do diploma

    constructor() ERC721("Certificado Tutoria", "CERT") Ownable(msg.sender) {}

    // Função para emitir um diploma para um aluno (studentAddress)
    function emitirDiploma(address studentAddress) public onlyOwner {
        uint256 tokenId = _nextTokenId++;
        _safeMint(studentAddress, tokenId);
    }
}