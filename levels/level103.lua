-- for stage 1, big power teaching

tilemap = {
    {1,1,1,1,1,1,1,1},
    {1,2,2,1,2,2,2,1},
    {1,2,2,2,2,2,2,1},
    {1,1,2,2,2,2,2,1},
    {1,1,1,1,1,1,1,1},

}
--create player
player = {
    {2,7}
}

staplayer = {
    
}
--box
stabox = {--x,y,lx,ly

}
--staticbox
boxes = {
    {3,4},
    {3,5},
}
--check
check = {
    {4,6},
    {4,5},
}

max_rewinder = 99

return tilemap, player, staplayer, stabox, check


