#!/bin/bash
dir="English-Mix"

echo "###############################################"
echo "Task 2.1 — Effect of Tokenization"
echo " "

###############################################
echo "Step 1: Simple Tokenization"
#Simple Tokenization is applied only to fair.test since the other files were already tokenized in the previous task.

cd Tools/
echo "perl tokenizer.pl -no-escape < ../$dir/Fair.test > ../$dir/Fair.test.tok"
perl tokenizer.pl -no-escape < ../$dir/Fair.test > ../$dir/Fair.test.tok
cd ..

###############################################
echo " "
echo "Step 2: Lowercasing"

for file in UNCorpus.train.tok UNCorpus.test.tok Bible.test.tok Fair.test.tok
do
    echo "Lowercasing $dir/$file..."
    tr '[:upper:]' '[:lower:]' < "$dir/$file" > "$dir/$file.lc"
done

###############################################
echo " "
echo "Step 3: Porter Stemming"

for file in UNCorpus.train.tok.lc UNCorpus.test.tok.lc Bible.test.tok.lc Fair.test.tok.lc
do
    echo "Stemming $dir/$file..."
    perl Tools/porter.pl < "$dir/$file" > "$dir/$file.port"
done

###############################################
echo " "
echo "Step 4: Byte Pair Encoding (BPE)"

echo "Learning BPE rules..."
subword-nmt learn-bpe < $dir/UNCorpus.train.tok.lc > $dir/bpe.rules

for file in UNCorpus.train.tok.lc UNCorpus.test.tok.lc Bible.test.tok.lc Fair.test.tok.lc
do
    echo "Applying BPE to $dir/$file..."
    subword-nmt apply-bpe -c $dir/bpe.rules < "$dir/$file" > "$dir/$file.bpe"
done

###############################################
echo " "
echo "Step 5: Training and Evaluation"

for v in raw tok tok.lc tok.lc.port tok.lc.bpe
do
    echo "-----------------------------------------------"
    echo "Processing variant: $v"
    
    # Select correct training file
    if [ "$v" == "raw" ]; then
        train_file="$dir/UNCorpus.train"
        test_UN="$dir/UNCorpus.test"
        test_Bible="$dir/Bible.test"
        test_Fair="$dir/Fair.test"
    else
        train_file="$dir/UNCorpus.train.$v"
        test_UN="$dir/UNCorpus.test.$v"
        test_Bible="$dir/Bible.test.$v"
        test_Fair="$dir/Fair.test.$v"
    fi

    lm_file="$dir/lm.$v"

    echo "Training LM..."
    ngram-count -text "$train_file" -order 3 -lm "$lm_file" -wbdiscount

    echo " "
    echo "Evaluating on UNCorpus.test..."
    ngram -lm "$lm_file" -order 3 -ppl "$test_UN"

    echo " "
    echo "Evaluating on Bible.test..."
    ngram -lm "$lm_file" -order 3 -ppl "$test_Bible"

    echo " "
    echo "Evaluating on Fair.test..."
    ngram -lm "$lm_file" -order 3 -ppl "$test_Fair"

done
