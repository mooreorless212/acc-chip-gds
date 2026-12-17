# ACC test chip — r17 tape-out GDS (GF180MCU, wafer.space 1x1, COB)

- Run: r17
- `chip_top.gds.gz`: gzip of `chip_top.gds`, top cell `chip_top`. Layer 999/0 documentation text removed.
- Checked with wafer.space precheck 1.8.3 `--cob` (PDK 18519922). ID cells hold the placeholder; wafer.space inserts the die ID.
- Checksums of the uncompressed GDS: `CHECKSUMS.txt`.
- Pinout (COB connector J1-J70): see the ACC r17 review pack, `04_PINOUT.xlsx`.

Supersedes the r16c GDS in the repository root (r16c pad assignment is not compatible with the stock COB board).

Verify: `gunzip -k chip_top.gds.gz && sha256sum chip_top.gds`
