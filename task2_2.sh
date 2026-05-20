#!/bin/bash
dir="English-Mix"

echo "###############################################"
echo "Task 2.2 — Effect of Training Size"
echo " "

###############################################
echo "Step 1: Creating Training Subsets"

for n in 70000 35000 17500 8750 4375
do
    echo "Creating $n line subset..."
    head -n $n $dir/UNCorpus.train.tok.lc > $dir/train_$n.tok.lc
done

###############################################
echo " "
echo "Step 2: Training and Evaluation"

for n in 70000 35000 17500 8750 4375
do
    echo "-----------------------------------------------"
    echo "Processing training size: $n lines"

    train_file="$dir/train_$n.tok.lc"
    lm_file="$dir/lm_$n"

    echo "Training LM..."
    ngram-count -text "$train_file" -order 3 -lm "$lm_file" -wbdiscount

    echo " "
    echo "Evaluating on UNCorpus.test..."
    ngram -lm "$lm_file" -order 3 -ppl "$dir/UNCorpus.test.tok.lc"

    echo " "
    echo "Evaluating on Bible.test..."
    ngram -lm "$lm_file" -order 3 -ppl "$dir/Bible.test.tok.lc"

    echo " "
    echo "Evaluating on Fair.test..."
    ngram -lm "$lm_file" -order 3 -ppl "$dir/Fair.test.tok.lc"

done
