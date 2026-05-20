#!/bin/bash
echo "###############################################"
echo "Fourth - For fun, generate some random UN resolution texts!"

echo "ngram -lm English-Mix/UNCorpus.train.tok.3.lm -gen 1"
ngram -lm English-Mix/UNCorpus.train.tok.3.lm -gen 1