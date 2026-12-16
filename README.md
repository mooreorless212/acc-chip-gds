# ACC test chip — r16c tape-out GDS (GF180MCU, wafer.space 1x1, COB)

- `chip_top.gds.gz`: gzip of `chip_top.gds` (300,289,936 bytes uncompressed), top cell `chip_top`.
- Source: precheck 1.8.3 `--cob` output of run r16c (PDK 18519922), ID cells placeholder FFFFFFFF.
- Checksums of the uncompressed GDS: see `CHECKSUMS.txt`.

Verify: `gunzip -k chip_top.gds.gz && sha256sum chip_top.gds`
