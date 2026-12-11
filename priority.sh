#!/usr/bin/env bash     
 SMALL_IS_HIGH=1

is_higher() {
    if (( SMALL_IS_HIGH )); then
        (( $1 < $2 ))
    else
        (( $1 > $2 ))
    fi
}


select_priority() {
    local best="" i p
    CANDIDATES=()

    for i in "${!priorities[@]}"; do
        
        [[ ${process_status[i]} == "ready" ]] || continue

        p=${priorities[i]}
        if [[ -z $best ]] || is_higher "$p" "$best"; then
            best=$p
            CANDIDATES=("$i")      
        elif (( p == best )); then
            CANDIDATES+=("$i")     
        fi
    done

    (( ${#CANDIDATES[@]} > 0 ))
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
    priorities=(3 1 1 -2)
    process_status=(ready ready ready not_arrived)
    select_priority && echo "candidates: ${CANDIDATES[*]}"     

    process_status=(ready finished finished ready)
    select_priority && echo "candidates: ${CANDIDATES[*]}"     

    process_status=(finished finished finished not_arrived)
    select_priority || echo "CPU idle"
fi
