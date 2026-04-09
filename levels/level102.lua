-- for stage 1, rewind teaching

tilemap = {
    {1,1,1,1,1,1,1,1},
    {1,2,2,2,2,2,2,1},
    {1,2,2,2,2,2,2,1},
    {1,1,1,1,1,1,1,1},

}
--create player
player = {
    {2,3}
}

staplayer = {
    
}
--box
stabox = {--x,y,lx,ly

}
--staticbox
boxes = {
    {2,4},
    {3,6},
}
--check
check = {
    {2,5},
    {3,5},
}

max_rewinder = 99


return tilemap, player, staplayer, stabox, check