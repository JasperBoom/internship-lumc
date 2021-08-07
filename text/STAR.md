# outFilterScoreMinOverLread: 0.66
* real: same as outFilterScoreMin, but  normalized to read
length (sum of mates' lengths for paired-end reads)

# outFilterScoreMin: 0
* int: alignment will be output only if its score is higher than or
equal to this value.

# outFilterMatchNminOverLread: 0.66
* real: same as outFilterMatchNmin, but normalized to the read length
(sum of mates' lengths for paired-end reads).

# outFilterMatchNmin: 0
* int: alignment will be output only if the number of matched bases is
higher than or equal to this value.

https://github.com/alexdobin/STAR/issues/169
https://groups.google.com/forum/#!msg/rna-star/UCUM5x9cXGk/VMuS0ZZtJMEJ

Set 0.66 to 0 and check what the average mapped length of the reads will become.


# Mattermost:
Hey Leon, we are apparently not the first to tackle
this "too short unmapped" in STAR:
* https://github.com/alexdobin/STAR/issues/169
* https://groups.google.com/forum/#!msg/rna-star/UCUM5x9cXGk/VMuS0ZZtJMEJ

The developer Alexander Dobin also points out that the arguments that Susan
suggested are the ones influencing this cut-off for "too short unmapped".
```
By default these parameters are equal to 0.66, i.e. if either the number of matched bases OR the alignment score (which is number of mapped bases + penalties) is < 66% of the read length, the alignment will not be output and will be reported as "too short".
```

I believe there is not a actual minimum read length parameter in STAR, not one
for actual number of bases anyway.
If I just search for read length or minimum/minimal in the STAR manual
I don't come across a option.
Just the options Susan mentioned.

Some people have suggested setting these values to 0 to achieve the
results they wanted.
I guess the 0.1 I am running right now will probably output a lot more reads,
but I could also just switch it to 0 now. What do you think?
