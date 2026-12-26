# MIPS Binomial Coefficients

Two small MIPS assembly programs that calculate combinations with a factorial subroutine. I wrote them for a computer architecture course at Harokopio University of Athens.

| File | What it calculates | Output |
|---|---|---|
| `combination.asm` | `5! / (2! · 3!)` | `10` |
| `binomial_row.asm` | `5! / (k! · (5 - k)!)` for every `k` from 0 to 5 | `1,5,10,10,5,1` |

The second one is a row of Pascal's triangle.

## Run it

Use the [MARS simulator](https://github.com/dpetersanderson/MARS), which needs Java:

```bash
java -jar Mars.jar nc combination.asm
java -jar Mars.jar nc binomial_row.asm
```

You can also open the files in the MARS window, assemble them and press Run.

## Changes since the coursework version

- In `binomial_row.asm`, every factorial call took 8 bytes from the stack and gave back only 4. The stack pointer now returns to where it started.
- The extra comma after the last number is gone.

Both programs were tested with MARS 4.6.

## Author

Alex Aratos
