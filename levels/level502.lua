-- for stage 4, spike and static box

tilemap_ori = {
    {1,1,1,1,1,1,1,1,1},
    {1,1,1,0,0,0,1,1,1},
    {1,1,1,0,0,0,1,1,1},
    {1,1,1,0,0,0,1,1,1},
    {1,1,1,1,0,1,1,1,1},
    {1,0,0,0,0,0,0,0,1},
    {1,0,0,0,0,0,0,0,1},
    {1,0,0,0,0,0,0,0,1},
    {1,0,0,0,0,0,0,0,1},
    {1,1,1,1,1,1,1,1,1},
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
    {3,8},
}

boxes = {
}

stabox = {
    {4,7},
    {5,7},
    {6,7},
}

magicbox = {
    {4,8},
    {5,8},
    {6,8},
}

check = {
    {4,2},
    {5,2},
    {6,2},
    {4,3},
    {5,3},
    {6,3},
}

max_rewinder = 10