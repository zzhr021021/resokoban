function anti_zero_mod(a,b)
    a = a % b
    if a == 0 then
        a = b
    end
    return a
end

-- calculate a player's state after it move
-- return 0 if no problem
-- return 1 if will meet a wall
-- return 2 if will die 
-- return -1 if error arises
function tile_player_state_after_move(ox, oy, dx, dy)
    if tilemap[ox] == nil then
        return -1
    end
    if tilemap[ox][oy] == nil then
        return -1
    end
    if tilemap[ox][oy] == 1 then
        return -1
    end

    local cx = ox + dx
    local cy = oy + dy
    while true do
        if tilemap[cx][cy] == 1 then
            return 1
        end
        if not some_box_in_here(cx, cy) then
            break
        end
        cx = cx + dx
        cy = cy + dy
    end

    if spike_in_here(ox + dx, oy + dy) then
        return 2
    end

    return 0
end

function something_in_here(the_thing, x, y)
    for i,row in ipairs(the_thing) do
        if row[1] == x and row[2] == y then
            return true
        end
    end
    return false
end

function box_in_here(x, y)
    return something_in_here(boxes, x, y)
end

function stabox_in_here(x, y)
    return something_in_here(stabox, x, y)
end

function magicbox_in_here(x, y)
    return something_in_here(magicbox, x, y)
end

function check_in_here(x, y)
    return something_in_here(check, x, y)
end

function player_in_here(x, y)
    return something_in_here(player, x, y)
end

function spike_in_here(x, y)
    return something_in_here(spike, x, y)
end

function staplayer_in_here(x, y)
    return something_in_here(staplayer, x, y)
end

function some_box_in_here(x, y)
    if box_in_here(x, y) or stabox_in_here(x, y) or magicbox_in_here(x, y) then
        return true
    end    
    return false
end

function notWall(x, y)
    return tilemap[x][y] ~= 1
end

function checkWin()
    for i,row in ipairs(check) do
        x,y,lx,ly = row[1],row[2],row[3],row[4]
        if not some_box_in_here(x, y) then
            return false
        end
    end

    for i,row in ipairs(boxes) do
        x,y = row[1],row[2]
        if not check_in_here(x,y) then
            return false
        end
    end

    for i,row in ipairs(stabox) do
        x,y = row[1],row[2]
        if not check_in_here(x,y) then
            return false
        end
    end

    for i,row in ipairs(magicbox) do
        x,y = row[1],row[2]
        if not check_in_here(x,y) then
            return false
        end
    end
    return true
end