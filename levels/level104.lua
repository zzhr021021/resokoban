-- for stage 1, a little complicated

tilemap = {
    {1,1,1,1,1,1,1,1,1},
    {1,2,2,2,2,2,2,2,1},
    {1,2,1,1,2,1,1,2,1},
    {1,2,1,1,2,1,1,2,1},
    {1,2,2,2,2,2,2,2,1},
    {1,2,1,1,2,1,1,2,1},
    {1,2,1,1,2,1,1,2,1},
    {1,2,2,2,2,2,2,2,1},
    {1,1,1,1,1,1,1,1,1},

}
--create player
player = {
    {2,2}
}

staplayer = {
    
}
--box
stabox = {--x,y,lx,ly

}
--staticbox
boxes = {
    {4,5},
    {5,4},
    {5,6},
    {6,5},
}
--check
check = {
    {5,5},
    {8,2},
    {2,8},
    {8,8},
}

max_rewinder = 99


return tilemap, player, staplayer, stabox, check
