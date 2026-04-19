# 11 – Math Instructions (ADD)

Switch-gated `ADD` block summing two DINT tags (`Value_A`, `Value_B`) into `Total_Value`.

**I/O:** Add_Sw (enable) → Total_Value = Value_A + Value_B.

![ADD instruction ladder logic](math_ADD.png)

**Note:** the ADD block only executes while its rung is true. Disabling `Add_Sw` freezes `Total_Value` at its last computed result even if `Value_A`/`Value_B` change afterward — math blocks in ladder logic are conditionally executed, not continuously-evaluated formulas.
