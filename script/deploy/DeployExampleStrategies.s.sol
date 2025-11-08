// SPDX-License-Identifier: GPL-3.0
pragma solidity ^0.8.25;

import "forge-std/Script.sol";

interface ISkyCompounderStrategyFactory {
    function createStrategy(
        string memory _name,
        address _management,
        address _keeper,
        address _emergencyAdmin,
        address _donationAddress,
        bool _enableBurning,
        address _tokenizedStrategyAddress
    ) external returns (address strategyAddress);
}

interface IMorphoCompounderStrategyFactory {
    function createStrategy(
        string memory _name,
        address _management,
        address _keeper,
        address _emergencyAdmin,
        address _donationAddress,
        bool _enableBurning,
        address _tokenizedStrategyAddress
    ) external returns (address strategyAddress);
}

contract DeployExampleStrategies is Script {
    // Mainnet addresses
    address constant USDC = 0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48;
    address constant DAI = 0x6B175474E89094C44Da98b954EedeAC495271d0F;
    address constant SKY_USDC_VAULT = 0x0650CAF159C5A49f711e8169D4336ECB9b950275; // Sky USDC compounder
    
    // Update these with YOUR deployed addresses
    address skyFactory = vm.envAddress("SKY_FACTORY_ADDRESS");
    address morphoFactory = vm.envAddress("MORPHO_FACTORY_ADDRESS");
    address yieldDonatingStrategy = vm.envAddress("YIELD_DONATING_STRATEGY_ADDRESS");
    
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(deployerPrivateKey);
        
        // Donation address (could be a multisig or splitter)
        address donationAddress = deployer; // Using deployer for testing
        
        vm.startBroadcast(deployerPrivateKey);
        
        console.log("Deployer:", deployer);
        console.log("Creating strategies...");
        
        // 1. Create Sky USDC Strategy
        address skyStrategy = ISkyCompounderStrategyFactory(skyFactory).createStrategy(
    "Sky USDC Public Goods",
    deployer,
    deployer,
    deployer,
    donationAddress,
    false,
    yieldDonatingStrategy
);
        
        console.log("Sky USDC Strategy deployed at:", skyStrategy);
        
        // 2. Create Morpho Strategy
        address morphoStrategy = IMorphoCompounderStrategyFactory(morphoFactory).createStrategy(
            "Morpho USDC Public Goods",
            deployer,
            deployer,
            deployer,
            donationAddress,
            false,
            yieldDonatingStrategy
        );
        
        console.log("Morpho USDC Strategy deployed at:", morphoStrategy);
        
        vm.stopBroadcast();
        
        console.log("\n=== Deployment Summary ===");
        console.log("Sky Strategy:", skyStrategy);
        console.log("Morpho Strategy:", morphoStrategy);
        console.log("Donation Address:", donationAddress);
    }
}