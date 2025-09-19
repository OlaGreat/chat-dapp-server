// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "../../lib/chainlink-local/src/data-feeds/interfaces/AggregatorV3Interface.sol";

contract Chainlink {
    AggregatorV3Interface internal dataFeedBtc_Eth;
    AggregatorV3Interface internal dataFeedEth_Usd;

    int public btc_eth;
    int public eth_usd;

    event dataFeedUpdated(string indexed pair, int256 indexed price);

    constructor(address aggregatorAddressBtc_Eth, address aggregatorAddressEth_Usd){
        dataFeedBtc_Eth = AggregatorV3Interface(aggregatorAddressBtc_Eth);
        dataFeedEth_Usd = AggregatorV3Interface(aggregatorAddressEth_Usd);
    }

    function getPrice() public  {
        getBtc_Eth();
        getEth_Usd();
    } 

    function getBtc_Eth() public returns (int) {
        ( /* uint80 roundId */, 
            int256 answer,
            /*uint256 startedAt*/,
            /*uint256 updatedAt*/,
            /*uint80 answeredInRound*/
        ) = dataFeedBtc_Eth.latestRoundData();
        btc_eth = answer;
        emit dataFeedUpdated("BTC/ETH", answer);
        
        return answer;
    }

    function getEth_Usd() public returns (int) {
        ( /* uint80 roundId */, 
            int256 answer,
            /*uint256 startedAt*/,
            /*uint256 updatedAt*/,
            /*uint80 answeredInRound*/
        ) = dataFeedEth_Usd.latestRoundData();
        eth_usd = answer;
        emit dataFeedUpdated("Eth/Usd", answer);
        return answer;
    }
}

// eth_usd = 0x694AA1769357215DE4FAC081bf1f309aDC325306