# Web3 for Zaga

Read public data from Ethereum and compatible networks. Works with native Zaga 1.2.1.
You do not need a wallet. The package has no task to sign or send transactions.

## Add Web3 to your project

Run this command from your project folder and review the permissions Zaga shows.

```
zaga add web3
```

Zaga 1.2.1 lists internet access and file storage when adding this package.
Web3 uses the internet for RPC requests. The package scanner also sees the name
`data` in the contract call fields. Web3 0.1.0 does not write files.

To choose this version explicitly, run `zaga add web3@0.1.0`.
You can also download the [Web3 0.1.0 archive](https://github.com/zaga-lang/ZAGA/raw/main/packages/web3-0.1.0.zip)
and compare its SHA-256 with the [package list](../list.json).

## Start offline

In a Zaga project, add the local archive. Give its full path if it is in another folder.

```
zaga add ./web3-0.1.0.zip
```

```zaga
use "web3"
say web3.parseUnits("1.25", 6)
say web3.formatUnits(1000000000000000001)
```

The results are `1250000` and `1.000000000000000001`. Use decimal text as input.
The package keeps amounts as exact whole numbers. It rejects extra decimal digits.

## Read a network

This example asks [PublicNode](https://ethereum.publicnode.com/) for the latest Ethereum block.
You can supply your own trusted RPC endpoint. The provider sees every address and request you send.

```zaga
use "web3"
node = web3.connect("https://ethereum-rpc.publicnode.com", {chain: 1, hybrid: true})
height = node.blockNumber()
say "Block", height
say "Gas price in gwei", web3.formatUnits(node.gasPrice(), 9)
```

`chain` checks the chain ID once on connection. The default timeout is 20 seconds.
Set `wait` to a value from 1 to 120 seconds. Use `hybrid: true` to require hybrid TLS
for every request and refuse redirects to another origin. Without this setting the normal
Zaga web policy applies, including its redirects. Use the final HTTPS URL of a trusted provider.
Plain HTTP endpoints are accepted only on localhost, 127.0.0.1 or [::1] for development.
The transport setting does not change a blockchain's signatures or verify a provider's answers.

## Read a public address

Use one block height for related reads. In this example the first argument is a public
account address and the second is an ERC-20 contract address on Ethereum.

```zaga
use "web3"
args = system.args()
node = web3.connect("https://ethereum-rpc.publicnode.com", {chain: 1, hybrid: true})
height = node.blockNumber()
say "ETH", web3.formatUnits(node.balance(args[1], height))
places = node.tokenDecimals(args[2], height)
say "Token", web3.formatUnits(node.tokenBalance(args[2], args[1], height), places)
```

## Tasks

The optional block can be a number or one of `latest` (default), `safe`, `finalized`, `pending` and `earliest`.
Providers differ in their support for block tags and historical reads.

| Node task | Result |
|---|---|
| `chainId()`, `blockNumber()` | Chain ID and current block height as whole numbers |
| `block(height)` | Block record with transaction hashes, or `nothing` |
| `balance(address, height)` | Native balance in the smallest units, wei on Ethereum |
| `nonce(address, height)` | Transaction count for the address |
| `gasPrice()` | Node's gas price in wei per gas on Ethereum |
| `codeAt(address, height)` | Bytecode as hex, or `0x` for empty code |
| `transaction(hash)`, `receipt(hash)` | Matching record, or `nothing` when the node has no result |
| `call(contract, data, height)` | Result of an eth_call simulation as hexadecimal bytes |
| `tokenBalance(contract, address, height)` | ERC-20 balance in base units |
| `tokenDecimals(contract, height)` | Token precision from the contract. This optional method can fail |
| `nftOwner(contract, tokenId, height)` | ERC-721 owner address for a numeric token ID |

Record fields keep the original RPC format. A missing receipt alone does not say why it is absent.
Use `web3.fromQuantity("0xff")` and `web3.quantity(255)` for hexadecimal quantities.
`web3.isAddress(value)` checks only the prefix and the 40 hex digits. It does not check mixed-case checksums.
`web3.formatUnits(raw, decimals)` and `web3.parseUnits(amount, decimals)` default to 18 decimals.
Values range from zero through the largest unsigned 256-bit integer.

Use `try` and `catch e` for failures. HTTP failures give `e.status`, and RPC errors give `e.code` and `e.method`.
The error omits the provider's response text. Never enter a wallet secret or recovery phrase.

## မြန်မာလို

Zaga 1.2.1 မှာ သုံးနိုင်ပါတယ်။ Project ဖိုင်တွဲထဲမှာ `zaga add web3` နဲ့ ထည့်ပါ။ ZIP ဖိုင် ဒေါင်းထားပြီးရင် `zaga add ./web3-0.1.0.zip` နဲ့လည်း ထည့်နိုင်ပါတယ်။
အင်တာနက်မလိုဘဲ ETH နဲ့ wei ပြောင်းတွက်ဖို့ ပထမနမူနာကို သုံးပါ။ Ethereum က အချက်အလက်တွေ ဖတ်ဖို့ ဒုတိယနမူနာကို သုံးပါ။
ငွေလွှဲတာ၊ လက်မှတ်ထိုးတာ မပါပါဘူး။ ကိုယ်ရေးအချက်အလက်နဲ့ ပိုက်ဆံအိတ်ရဲ့ လျှို့ဝှက်သော့ကို မထည့်ပါနဲ့။
`hybrid: true` က ချိတ်ဆက်မှုအတွက် Hybrid TLS မဖြစ်မနေ သုံးစေပါတယ်။

## References

[Ethereum JSON-RPC](https://ethereum.org/developers/docs/apis/json-rpc/) · [RPC values](https://eips.ethereum.org/EIPS/eip-1474) · [ERC-20](https://eips.ethereum.org/EIPS/eip-20) · [ERC-721](https://eips.ethereum.org/EIPS/eip-721)
