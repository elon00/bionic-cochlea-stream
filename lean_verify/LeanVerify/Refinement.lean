import LeanVerify.Correctness
namespace LeanVerify
def bionic_cochlea_streamInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bionic_cochlea_streamMint bionic_cochlea_streamInit 2 (2 * bionic_cochlea_streamUnitCostWei)).isSome = true := by decide
example : bionic_cochlea_streamMint { bionic_cochlea_streamInit with locked := 2 } 1 bionic_cochlea_streamUnitCostWei = none := by decide
example : bionic_cochlea_streamAcceptOwner bionic_cochlea_streamInit 0 = none := by decide
end LeanVerify
