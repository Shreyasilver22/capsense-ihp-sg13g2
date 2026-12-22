gds flatglob VIA_*
gds read $::env(GDSF)
load $::env(TOP)
select top cell
#
#
#
#
select top cell
port makeall
extract path /tmp/pexext
extract do local
extract all
ext2spice lvs
ext2spice cthresh $::env(CTH)
ext2spice rthresh infinite
ext2spice -p /tmp/pexext -o $::env(OUTF)
quit -noprompt
