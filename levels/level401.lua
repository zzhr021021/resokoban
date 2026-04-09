-- for stage 4, spike and static box

tilemap_ori = {
    {1,1,1,1,1,1,1},
    {1,0,0,0,0,0,1},
    {1,0,0,0,0,0,1},
    {1,0,0,0,0,0,1},
    {1,0,0,0,0,0,1},
    {1,0,0,0,0,0,1},
    {1,0,0,0,0,0,1},
    {1,1,1,1,1,1,1},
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
    {3,7},
}

boxes = {
    {4,6},
}

magicbox = {
    {4,4},
}

spike = {
    {4,3},
    {3,2},
    {5,2},
}

check = {
    {4,2},
    {4,4},
}

max_rewinder = 10