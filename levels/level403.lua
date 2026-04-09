tilemap_ori = {
    {1,1,1,1,1,1,1,1,1},
    {1,1,1,1,0,1,1,1,1},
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
    {4,7},
}

boxes = {
    {5,4},


}

stabox = {
    {4,6},

}

magicbox = {
    {5,6},
    {6,6},
}

spike = {
    {4,3},
    {5,3},
    {6,3},
    {4,4},
    {5,4},
    {6,4},
    {4,5},
    {5,5},
    {6,5},
}

check = {
    {4,6},
    {5,6},
    {6,6},
    {5,2},
}

max_rewinder = 10