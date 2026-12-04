function find_dist(d)
    dist = 0
    id = 1
    for x in d
        new = findfirst(raw_pat .== x)
        if new == id
            dist += n
        else
            increment = mod(new - id,n)
            dist += increment
            id = new
        end
    end
    return dist
end

const raw_pat = collect("roygbv")
const n = length(raw_pat)

function find_resort(d)
    resort_order = vcat(raw_pat[1],reverse(raw_pat[2:end]))
    d_res_ids = [findfirst(resort_order .== x) for x in d]
    resorting = sortperm(d_res_ids)
    return d[resorting]
end

function day2()
    d = read("Data\\day2.txt",String)
    d2 = find_resort(d)
    find_dist(d),find_dist(d2)
end