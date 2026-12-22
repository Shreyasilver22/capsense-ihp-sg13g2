gds read $::env(GDSF)
load $::env(TOP)
select top cell
drc style drc(full)
drc euclidean on
drc check
drc catchup
set r [drc listall why]
set n 0
foreach {w b} $r { puts "DRCM [llength $b] $w  [lrange [lindex $b 0] 0 3]"; incr n [llength $b] }
puts "DRCM TOTAL $n"
quit -noprompt
