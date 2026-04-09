-- for stage 4, spike and static box

tilemap_ori = {
    {1,1,1,1,1,1,1,1,1},
    {1,0,0,0,0,0,0,0,1},
    {1,0,0,0,0,0,0,0,1},
    {1,0,0,0,0,0,0,0,1},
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
    {5,7},

}

magicbox = {
    
}

spike = {
    {2,7},
    {2,8},
    {3,4},
    {3,5},
    {4,3},
    {4,4},
    {4,5},
    {4,7},
    {5,6},
    {6,3},
    {6,4},
    {6,6},
    {7,4},
    {7,8},

}

check = {
    {5,3},
}

max_rewinder = 10