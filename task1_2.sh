#!/bin/bash
echo "###############################################"
echo "Second - Create the LM"

echo "ngram-count -text English-Mix/UNCorpus.train.tok -order 3 -lm English-Mix/UNCorpus.train.tok.3.lm -addsmooth 0.01"
ngram-count -text English-Mix/UNCorpus.train.tok -order 3 -lm English-Mix/UNCorpus.train.tok.3.lm -addsmooth 0.01


