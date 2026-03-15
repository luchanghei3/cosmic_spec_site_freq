cd ..

mkdir -p site_freq

for f in *.tsv
do
    name=$(basename "$f" _unique_sites.tsv)

    awk -F'\t' '
    {
        site=$23
        sample=$4

        key=site"\t"sample
        if(!(key in seen)){
            seen[key]=1
            site_count[site]++
        }

        if(!(sample in sample_seen)){
            sample_seen[sample]=1
            total_sample++
        }
    }
    END{
        for(s in site_count){
            freq=site_count[s]/total_sample
            print s,site_count[s],total_sample,freq
        }
    }' OFS='\t' "$f" \
    > ./site_freq/${name}.freq.tsv

done
