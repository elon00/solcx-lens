-- Grounded in solcx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def solcx_lensUnitCostWei : Nat := 100000
def solcx_lensMaxCap : Nat := 10000
def solcx_lensDecimals : Nat := 18
inductive SolcxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
