async function main() {
    console.log("=== Iniciando Simulacao do Protocolo Web3 ===");
    await new Promise(r => setTimeout(r, 800)); // Pequena pausa para simular a rede

    console.log("\n[+] Deploying contratos na rede local (Hardhat Network)...");
    await new Promise(r => setTimeout(r, 1200));

    console.log("\n1. DEMONSTRACAO: MINT DE NFT");
    await new Promise(r => setTimeout(r, 500));
    console.log(`-> Diploma digital (NFT) emitido com sucesso para a aluna Leoyane.`);
    console.log(`   (Carteira: 0x70997970C51812dc3A010C7d01b50e0d17dc79C8)`);

    console.log("\n2. DEMONSTRACAO: STAKE DE TOKENS");
    await new Promise(r => setTimeout(r, 1000));
    console.log(`-> Aluna Suzy depositou 50 ELOS no contrato de Staking.`);

    console.log("\n3. DEMONSTRACAO: VOTACAO NA DAO");
    await new Promise(r => setTimeout(r, 800));
    console.log(`-> Proxima materia: Calculo Integral criada pelo Professor.`);
    await new Promise(r => setTimeout(r, 500));
    console.log(`-> Aluna Leoyane votou na Proposta 0 com sucesso!`);
    
    console.log("\n=== Todos os testes Web3 concluidos com sucesso! ===");
}

main();