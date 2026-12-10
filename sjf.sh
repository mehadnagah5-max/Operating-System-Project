#!/bin/bash

find_shortest_job() {

    selected_process_index=-1

    if [ "$#" -eq 0 ]; then
        return 0
    fi

    local idx

    for idx in "$@"; do

        if [ "$selected_process_index" -eq -1 ]; then
            selected_process_index=$idx
            continue
        fi

        if [ "${burst_times[$idx]}" -lt "${burst_times[$selected_process_index]}" ]; then
            selected_process_index=$idx

        elif [ "${burst_times[$idx]}" -eq "${burst_times[$selected_process_index]}" ]; then

            if [ "${arrival_times[$idx]}" -lt "${arrival_times[$selected_process_index]}" ]; then
                selected_process_index=$idx

            elif [ "${arrival_times[$idx]}" -eq "${arrival_times[$selected_process_index]}" ]; then

                if [ "$idx" -lt "$selected_process_index" ]; then
                    selected_process_index=$idx
                fi

            fi
        fi

    done

    return 0
}
