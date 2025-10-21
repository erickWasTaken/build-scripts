#!/bin/bash

echo "::IN RUN.SH::"

rebuild=false
debugger=false

while [[ $# -gt 0 ]];do
    case "$1" in
        -r|--rebuild)
            rebuild=true 
            shift # break goes to next iteration
            ;;

        -d|--debugger)
            echo "running with debugger..."
            debugger=true 
            shift
            ;;

        *)
            echo "unknown option:" "$1"
            exit 1 # exit out of while loop
            ;;
    esac
done

if $rebuild; then
    ./build.sh
    status=$?
fi

if [[ $status -ne 0 ]];then
    echo "execution failed! error: " $status
    rerun=""
    read -p "re-run program with debugger(GDB)? " rerun
    
    case ${rerun:0:1} in
        y|Y)
            ./run.sh -d
            ;;
        *)
            exit 1
            ;;
    esac

    exit 1
fi

if $debugger; then
    cd builds; gdb ./linux 
else
    cd builds; ./linux 
fi


