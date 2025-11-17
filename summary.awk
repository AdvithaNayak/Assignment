#!/usr/bin/awk -f

BEGIN { p=0; s=0; v=0 }

$0 ~ /Total Power/ { p=1; total=$NF }
$0 ~ /Slack/ { s=1; if ($NF < 0) v++ }

END {
    if (p) {
        print "POWER REPORT"
        print "Total Power:", total
    } else if (s) {
        print "TIMING REPORT"
        print "Number of Violations:", v
    } else {
        print "UNKNOWN REPORT"
    }
}
#!/usr/bin/awk -f

/Total Power/ {
    print "POWER REPORT"
    print $0
    found=1
    next
}

/Slack/ {
    print "TIMING REPORT"
    print "Number of violations =", ++viol
    found=1
}

END {
    if (!found)
        print "UNKNOWN REPORT"
}
