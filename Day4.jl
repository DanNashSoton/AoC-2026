function test_length(l,i,n)
    for j in 1:i
        colour = l[j]
        for k in range(start=j+i,step=i,stop=n)
            l[k] == '?' && continue
            colour == '?' && (colour = l[k]; continue)
            colour != l[k] && return false
        end
    end
    return true
end

function find_pattern(l)
    n = length(l)
    for i in 1:n
        test_length(l,i,n) && return i
    end
end

function day4()
    d  = collect(eachline(joinpath("Data", "day4.txt")));
    p1 = sum([find_pattern(collect(l)) for l in d]);
    p2 = find_pattern(collect(*(d...)));
    return p1,p2
end