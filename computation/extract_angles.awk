BEGIN {
    OFS = "\t"
    print "structure_id", "source_file", "chain", "residue", "alpha", "epsilon"
}

$1 ~ /^#/ { next }
$1 == "WARNING:" { next }
NF < 4 { next }

{
    key = $1 SUBSEP $2
    chain[key] = $1
    residue[key] = $2

    if ($3 == "alpha") {
        alpha[key] = $4
    } else if ($3 == "epsilon") {
        epsilon[key] = $4
    }
}

END {
    for (key in chain) {
        split(key, parts, SUBSEP)
        a = (key in alpha) ? alpha[key] : "NA"
        e = (key in epsilon) ? epsilon[key] : "NA"
        print structure_id, source_file, chain[key], residue[key], a, e
    }
}
