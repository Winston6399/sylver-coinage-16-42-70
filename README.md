# The replies 42 and 70 after the opening 16 in Sylver Coinage

**Shifan Zhang** · [Read the preprint (PDF)](paper/preprint.pdf) · [LaTeX source](paper/main.tex) · [Reproduction instructions](REPRODUCE.md)

After the opening 16, a player who replies 42 or 70 gives the opening player a winning response: name the other number. In the resulting position ⟨16,42,70⟩ the player to move loses with optimal play. The outcome after 16 alone remains open.

The paper shows that 70 is the least winning response to 42, and 42 is the least **even** winning response to 70. Every even fourth move has a winning counter of at most 417, and some even fourth move requires 417. The largest odd fourth move with an even winning counter is 1835.

## Check the main result

From the repository root, run the following command with Python 3.10 or newer. The script uses the standard library, replays the archived computations and compares the three resulting JSON objects with their reference records.

```sh
python -B verify.py
```

The [reproduction guide](REPRODUCE.md) also describes how to enumerate the 11,503 one-move predecessors, regenerate the computational tables with two C implementations and check the selected formal results using Lean 4.24.0. The numerical outcome of the full position relies on computational certificates. The Lean development checks the reductions and selected finite results.

## Attribution and prior work

Shifan Zhang selected the problem, directed the search toward previously unreported results and requested formal and computational verification. OpenAI Codex developed the arguments, wrote and ran the programs, compared the results with public records and drafted the manuscript. The paper cites earlier computations, including HooveSec's attempt at the same position. The [priority audit (in Chinese)](sylver16/advance/records/42与70全球优先权核查.md) links to the dated public records.
