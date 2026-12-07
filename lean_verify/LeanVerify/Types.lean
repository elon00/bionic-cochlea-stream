-- Grounded in bionic-cochlea-stream (contracts/QmoosaLaunchpadToken.sol, src/qmoosa_core/agentic_chatbots.py, src/qmoosa_core/conway.py, src/qmoosa_core/multiwallet_qr.py)
namespace LeanVerify
def bionic_cochlea_streamUnitCostWei : Nat := 100000
def bionic_cochlea_streamMaxCap : Nat := 10000
def bionic_cochlea_streamDecimals : Nat := 18
inductive BionicCochleaStreamErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
