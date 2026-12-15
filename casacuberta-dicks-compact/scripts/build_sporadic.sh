#!/usr/bin/env bash
# Build the heaviest modules one at a time (each peaks at 5-12 GB; lake would run them in parallel
# and get OOM-killed), then the given targets (default: CDCompact.OS.ThmA.Main).
set -u
cd "$(dirname "$0")/.."
P=CDCompact.FiniteSimpleGroups.Sporadic
MODS="MathieuCarriers Mathieu.CarriersM23M24 Mathieu.M22Four HS.HSFour J2.J2Four McL.McLFour Co3.Co3Four Suz.SuzFour Co2.Co2Four
Fi22.Fi22Four Ru.RuTables Ru.RuRels Ru.RuK1 Ru.RuGen Ru.RuFour
J4.J4Base J4.J4Mem J4.J4Gen J4.J4Inv J4.J4Wit1 J4.J4Wit2 J4.J4Wit3 J4.J4Wit4 J4.J4Four
J3.J3Model J3.J3Base J3.J3Inv J3.J3Wit J3.J3Four
He.HeWit He.HeTables He.HeInv He.HeK1 He.HeK2 He.HeK3 He.HeK4 He.HeFour
Co1.Co1Model Co1.Co1Base Co1.Co1Mem Co1.Co1Gen Co1.Co1Inv Co1.Co1Wit1 Co1.Co1Wit2 Co1.Co1Wit3 Co1.Co1Wit4 Co1.Co1Four
Th.ThGens Th.ThModel Th.ThBase Th.ThInv Th.ThWit1L1 Th.ThWit1 Th.ThWit2L1 Th.ThWit2 Th.ThWit3L1 Th.ThWit3 Th.ThWit4L1 Th.ThWit4L2 Th.ThWit4 Th.ThFour
ONan.ONGens ONan.ONRel1 ONan.ONRel2 ONan.ONModel ONan.ONLit1 ONan.ONLit2 ONan.ONLit3 ONan.ONLit4 ONan.ONBase ONan.ONInv ONan.ONWit1 ONan.ONWit2 ONan.ONWit3 ONan.ONWit4 ONan.ONFour
HN.HNGens HN.HNRel1 HN.HNRel2 HN.HNModel HN.HNLit1 HN.HNLit2 HN.HNLit3 HN.HNLit4 HN.HNBase HN.HNInv HN.HNWit1 HN.HNWit2 HN.HNWit3 HN.HNWit4 HN.HNFour
Ly.LyGens Ly.LyRel1 Ly.LyRel2 Ly.LyRel3 Ly.LyRel4 Ly.LyModel Ly.LyLit1 Ly.LyLit2 Ly.LyLit3 Ly.LyLit4 Ly.LyBase Ly.LyInv Ly.LyWit1 Ly.LyWit2 Ly.LyWit3 Ly.LyWit4 Ly.LyFour
Fi23.Fi23Gens Fi23.Fi23Rel1 Fi23.Fi23Rel2 Fi23.Fi23Rel3 Fi23.Fi23Rel4 Fi23.Fi23Rel5 Fi23.Fi23Model Fi23.Fi23Lit1 Fi23.Fi23Lit2 Fi23.Fi23Lit3 Fi23.Fi23Lit4 Fi23.Fi23Lit5 Fi23.Fi23Lit6 Fi23.Fi23Lit7 Fi23.Fi23Lit8 Fi23.Fi23Lit9 Fi23.Fi23Lit10 Fi23.Fi23Lit11 Fi23.Fi23Lit12 Fi23.Fi23Lit13 Fi23.Fi23Lit14 Fi23.Fi23Lit15 Fi23.Fi23Lit16 Fi23.Fi23Lit17 Fi23.Fi23Lit18 Fi23.Fi23Lit19 Fi23.Fi23Lit20 Fi23.Fi23Lit21 Fi23.Fi23Lit22 Fi23.Fi23Base Fi23.Fi23Inv Fi23.Fi23Wit1 Fi23.Fi23Wit2 Fi23.Fi23Wit3 Fi23.Fi23Wit4 Fi23.Fi23Four
J1.J1Data J1.J1Model J1.J1Checks
Tits.TitsGen Tits.TitsBridge Tits.TitsCert Tits.TitsTab Tits.TitsK1 Tits.TitsK2 Tits.TitsK3 Tits.TitsK4 Tits.TitsFour
Fi24.Fi24Blocks Fi24.Fi24Kill Fi24.Fi24Paths Fi24.Fi24Collapse Fi24.Fi24Four
CoxeterFamily B.BPaths B.BCollapse B.BKill B.BFour
M.MPaths M.MCollapse M.MKill M.MFour"
filt() { grep -v '^✔\|^warning\|^⚠' | grep -E 'error|Build completed|^✖' | head -10; }
for m in $MODS; do
  echo "== $m"
  LEAN_NUM_THREADS=2 lake build "$P.$m" 2>&1 | filt
done
O=CDCompact.FiniteSimpleGroups.U3.OddConcrete
for m in $O.Q3K $O.Q5K $O.Q5Quot CFSG.Walter.J1Props.ConjCheck; do
  echo "== $m"
  LEAN_NUM_THREADS=1 lake build "$m" 2>&1 | filt
done
[ $# -eq 0 ] && set -- CDCompact.OS.S7.Prop72 CDCompact.OS.ThmA.Main
for t in "$@"; do
  echo "== $t"
  LEAN_NUM_THREADS=2 lake build "$t" 2>&1 | filt
done
