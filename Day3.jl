function solve3(d)
    reform = permutedims(reduce(hcat,[collect(x) for x in d]))
    a,b = size(reform)
    locs = findall(reform .== '#')
    n = length(locs)
    p1 = 0
    p2 = 0
    for i in 1:n-1, j in i+1:n
        dx = locs[j][1] - locs[i][1]
        dy = locs[j][2] - locs[i][2]
        dx > 0 && continue
        dy < 0 && continue
        targ1 = locs[i] + CartesianIndex(dy,-dx)
        targ2 = locs[j] + CartesianIndex(dy,-dx)
        bounds_check(a,b,targ1) && continue
        bounds_check(a,b,targ2) && continue
        val = (reform[targ1] == '#') && (reform[targ2] == '#')
        (dx == 0) && (p1 += val)
        p2 += val
    end
    return p1, p2
end

function bounds_check(a,b,loc)
    loc[1] < 1 && return true
    loc[2] < 1 && return true
    loc[1] > a && return true
    loc[2] > b && return true
    return false
end

function day3()
    d = readlines(joinpath("Data","day3.txt"))
    solve3(d)
end