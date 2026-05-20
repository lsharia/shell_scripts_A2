#!/bin/bash
dir="English-Mix"

echo "###############################################"
echo "Task 2.3 — Effect of LM Order"
echo " "

###############################################
echo "Training and Evaluation"

for order in 1 2 3 4 5
do
    echo "-----------------------------------------------"
    echo "Processing order: $order"

    train_file="$dir/UNCorpus.train.tok.lc"
    lm_file="$dir/lm.tok.lc.order$order"

    echo "Training LM..."
    ngram-count -text "$train_file" -order $order -lm "$lm_file" -wbdiscount

    echo " "
    echo "Evaluating on UNCorpus.test..."
    ngram -lm "$lm_file" -order $order -ppl "$dir/UNCorpus.test.tok.lc"

    echo " "
    echo "Evaluating on Bible.test..."
    ngram -lm "$lm_file" -order $order -ppl "$dir/Bible.test.tok.lc"

    echo " "
    echo "Evaluating on Fair.test..."
    ngram -lm "$lm_file" -order $order -ppl "$dir/Fair.test.tok.lc"

done