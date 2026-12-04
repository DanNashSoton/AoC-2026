read_input(path = joinpath("Data", "day1.txt")) = parse.(Int, eachline(path))

function fast_count(d)
    counts = Dict{Int,Int}()
    for x in d
        if haskey(counts,x)
            counts[x] = counts[x]+1
        else
            counts[x] = 1
        end
    end
    return counts
end

function solve1(d)
    counts = fast_count(d)
    codes = collect(keys(counts))
    ranks = sortperm(getindex.(Ref(counts),codes))
    prod(codes[ranks[end-2:end]]),prod(codes[ranks[1:3]])
end

function day1()
    d = read_input()
    solve1(d)
end