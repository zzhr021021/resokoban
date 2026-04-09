tilemap_ori = {
    {1,1,1,1,1,1,1,1},
    {1,1,1,0,0,1,1,1},
    {1,1,0,0,0,0,0,1},
    {1,1,0,0,0,0,0,1},
    {1,1,1,1,0,1,1,1},
    {1,1,1,0,0,0,1,1},
    {1,1,1,0,0,0,1,1},
    {1,1,1,1,1,1,1,1},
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
    {4,3},
}

magicbox = {
    {4,4},
}

boxes = {
    {5,3}
}

stabox = {
    {6,4},
}

check = {
    {4,6},
    {5,6},
    {5,7},
}