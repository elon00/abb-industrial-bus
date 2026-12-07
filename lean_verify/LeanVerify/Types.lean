-- Grounded in abb-industrial-bus (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def abb_industrial_busUnitCostWei : Nat := 100000
def abb_industrial_busMaxCap : Nat := 10000
def abb_industrial_busDecimals : Nat := 18
inductive AbbIndustrialBusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
