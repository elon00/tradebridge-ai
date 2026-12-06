-- Grounded in tradebridge-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def tradebridge_aiQuotaCap : Nat := 10000
def tradebridge_aiEpochUnit : Nat := 100000
inductive TradebridgeAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify
