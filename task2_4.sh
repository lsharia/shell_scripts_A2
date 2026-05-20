#!/bin/bash
dir="English-Mix"

echo "###############################################"
echo "Task 2.4 — Effect of Smoothing Method"
echo " "

###############################################
echo "Training and Evaluation"

train_file="$dir/UNCorpus.train.tok.lc"

for smoothing in Add-1 Add-0.1 Good-Turing Witten-Bell Kneser-Ney
do
    echo "-----------------------------------------------"
    echo "Processing smoothing: $smoothing"

    if [ "$smoothing" == "Add-1" ]; then
        lm_file="$dir/lm.tok.lc.add1"
        flag="-addsmooth 1"
    elif [ "$smoothing" == "Add-0.1" ]; then
        lm_file="$dir/lm.tok.lc.add0.1"
        flag="-addsmooth 0.1"
    elif [ "$smoothing" == "Good-Turing" ]; then
        lm_file="$dir/lm.tok.lc.gt"
        flag=""
    elif [ "$smoothing" == "Witten-Bell" ]; then
        lm_file="$dir/lm.tok.lc.wb"
        flag="-wbdiscount"
    elif [ "$smoothing" == "Kneser-Ney" ]; then
        lm_file="$dir/lm.tok.lc.kn"
        flag="-kndiscount"
    fi

    echo "Training LM..."
    ngram-count -text "$train_file" -order 5 -lm "$lm_file" $flag

    echo " "
    echo "Evaluating on UNCorpus.test..."
    ngram -lm "$lm_file" -order 5 -ppl "$dir/UNCorpus.test.tok.lc"

    echo " "
    echo "Evaluating on Bible.test..."
    ngram -lm "$lm_file" -order 5 -ppl "$dir/Bible.test.tok.lc"
    
    echo " "
    echo "Evaluating on Fair.test..."
    ngram -lm "$lm_file" -order 5 -ppl "$dir/Fair.test.tok.lc"

done