# 05 – Fundamentals of Logic (NAND)

Single-rung ladder program implementing NAND logic: `Y = NOT(A AND B)`.

**I/O:** Input A, Input B → Output Y.

![NAND logic ladder rung](nand_logic.png)

**Note:** implemented with two reverse (normally-closed / XIO) contacts in **parallel**, not two direct contacts in series. Series contacts = AND, parallel contacts = OR, and inverting both inputs before OR-ing them gives NAND by De Morgan's theorem — there's no dedicated "NAND" instruction in ladder logic.
