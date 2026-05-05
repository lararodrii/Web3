// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
// 1. Importamos a interface do Oráculo da Chainlink
import "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract StakingTutoria is ReentrancyGuard {
    IERC20 public stakingToken;
    // 2. Criamos a variável que vai apontar para o Oráculo
    AggregatorV3Interface internal priceFeed;
    
    mapping(address => uint256) public saldosStaking;

    // 3. Atualizamos o construtor para receber o endereço do token E o endereço do Oráculo
    constructor(address _stakingToken, address _priceFeedAddress) {
        stakingToken = IERC20(_stakingToken);
        // Inicializamos o Oráculo apontando para o endereço fornecido (na testnet Sepolia)
        priceFeed = AggregatorV3Interface(_priceFeedAddress);
    }

    function depositar(uint256 _quantidade) external {
        require(_quantidade > 0, "Quantidade deve ser maior que zero");
        stakingToken.transferFrom(msg.sender, address(this), _quantidade);
        saldosStaking[msg.sender] += _quantidade;
    }

    // 4. Função para consultar o preço atual do ETH no mundo real via Oráculo
    function getLatestPrice() public view returns (int) {
        (
            /* uint80 roundID */,
            int price,
            /* uint startedAt */,
            /* uint timeStamp */,
            /* uint80 answeredInRound */
        ) = priceFeed.latestRoundData();
        return price;
    }

    // 5. Atualizamos a função de saque para incluir a lógica do Oráculo
    function sacar(uint256 _quantidade) external nonReentrant {
        require(saldosStaking[msg.sender] >= _quantidade, "Saldo insuficiente");
        
        saldosStaking[msg.sender] -= _quantidade;
        
        // Simulação: Consulta o preço do ETH em USD (vem com 8 casas decimais)
        int ethPrice = getLatestPrice();
        uint256 quantidadeFinal = _quantidade;

        // Se o ETH estiver valendo mais de 3000 dólares (3000 * 10^8), damos um bônus de 10%
        if (ethPrice > 300000000000) {
            quantidadeFinal = _quantidade + (_quantidade / 10);
        }

        stakingToken.transfer(msg.sender, quantidadeFinal);
    }
}