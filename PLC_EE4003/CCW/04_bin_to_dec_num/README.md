# 04 – Number Systems and Codes

Eight switches (SW0–SW7) each drive one bit of a `Binary_Input` (USINT) tag via individual rungs, then a `MOV` instruction copies the value into `Decimal_Value`.

![Binary-to-decimal ladder logic](bin_to_dec_num.png)

**Note:** the `MOV` instruction doesn't actually convert anything — it just copies the bit pattern. The "conversion" happens because CCW always displays numeric tags in decimal, regardless of how the bits were set. SW0 is the LSB, SW7 the MSB.
