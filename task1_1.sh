#!/bin/bash
echo "###############################################"
echo "First - Tokenize the texts"

cd Tools/

echo "perl tokenizer.pl -no-escape < ../English-Mix/UNCorpus.train > ../English-Mix/UNCorpus.train.tok"
perl tokenizer.pl -no-escape < ../English-Mix/UNCorpus.train > ../English-Mix/UNCorpus.train.tok

echo "perl tokenizer.pl -no-escape < ../English-Mix/UNCorpus.test > ../English-Mix/UNCorpus.test.tok"
perl tokenizer.pl -no-escape < ../English-Mix/UNCorpus.test > ../English-Mix/UNCorpus.test.tok

echo "perl tokenizer.pl -no-escape < ../English-Mix/Bible.test > ../English-Mix/Bible.test.tok"
perl tokenizer.pl -no-escape < ../English-Mix/Bible.test > ../English-Mix/Bible.test.tok
cd ..

