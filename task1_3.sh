#!/bin/bash
echo "###############################################"
echo "Third - Compute Perplexity"

echo "ngram -lm English-Mix/UNCorpus.train.tok.3.lm -order 3 -ppl English-Mix/UNCorpus.test.tok"
ngram -lm English-Mix/UNCorpus.train.tok.3.lm -order 3 -ppl English-Mix/UNCorpus.test.tok

echo "ngram -lm English-Mix/UNCorpus.train.tok.3.lm -order 3 -ppl English-Mix/Bible.test.tok"
ngram -lm English-Mix/UNCorpus.train.tok.3.lm -order 3 -ppl English-Mix/Bible.test.tok