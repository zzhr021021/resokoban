tilemap_ori = {
    {1,1,1,1,1,1,1,1,1,1,1},
    {1,0,0,0,0,0,0,1,1,1,1},
    {1,1,1,1,1,0,0,0,0,0,1},
    {1,1,1,1,1,1,1,1,1,1,1},
}

len1 = #tilemap_ori
len2 = #tilemap_ori[1]
tilemap = {}

for i = 1,len2,1 do
    tp = {}
    for j = 1,len1,1 do
        table.insert(tp, tilemap_ori[j][i])
    end
    table.insert(tilemap, tp)
end

player = {
    {2,2},
}

magicbox = {
    {3,2},
}

stabox = {
    {9,3}
}

check = {
    {3,2},
    {10,3},
}

max_rewinder = 3