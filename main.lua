-- debug mode
DEBUG = true

-- const direction
DIR_STR = {}
DIR_STR["right"] = {1, 0}
DIR_STR["left"] = {-1, 0}
DIR_STR["up"] = {0, -1}
DIR_STR["down"] = {0, 1}

-- screen size
SCREEN_WIDTH, SCREEN_HEIGHT = love.window.getDesktopDimensions()

-- the designing version app size
windowWidth = 1280
windowHeight = 720

window_width_center = windowWidth / 2
window_height_center = windowHeight / 2

-- music
SET_START_MUSIC_ON_OFF = false

-- the fade cover
FADE_TIME = 0.3
DISABLE_TIME = 0.5
BLANK_TIME = 0.1

cover = {}
cover.timer = 0.4
cover.changeroomto = "mainmenu"

-- some tile data
PIXEL_SQUARE_WIDTH = 64
IMG_WIDTH = PIXEL_SQUARE_WIDTH
IMG_HEIGHT = PIXEL_SQUARE_WIDTH

love.window.setMode(windowWidth, windowHeight, 
                    {fullscreen = false, fullscreentype = "desktop", 
                    resizable = true, borderless = false, vsync = true})

mainmenuString = "mainmenu"
levelselectString = "levelselect"
ingameString = "ingame"

mainMenuButtons = {}
mainMenuButtons[1] = {376, 350, 360, 72, "Start"}
mainMenuButtons[2] = {376, 450, 360, 72, "Music"}
mainMenuButtons[3] = {376, 550, 360, 72, "Quit"}
mainMenuButtonSelect = 1
mainMenuButtonCount = #mainMenuButtons

-- the yellow square in main menu, can highlight where is selected
mainMenuButtonSquare = {376, 350, 360, 72}
mainMenuButtonSquare.x = 376
mainMenuButtonSquare.y = 350
mainMenuButtonSquare.width = 360
mainMenuButtonSquare.height = 72
mainMenuButtonSquare.ytarget = 350

onlymusic = love.audio.newSource("music/_-_Ray-_-_ - Clouds.mp3", "stream")
onlymusic:setLooping(true)

function love.load()
    require 'src.get_globals'

    -- set window icon, title
    local icon = love.image.newImageData('sprites/player.png')
    love.window.setIcon(icon)
    love.window.setTitle("RESOKOBAN")

    -- required libs
    local lib_tick = require 'tick'
    local lib_sc = require 'lib/setColor'
    local lib_ge = require 'lib/gameEvent'
    local lib_algo = require 'lib/algorithm'
    local 

    -- music
    music_is_playing = SET_START_MUSIC_ON_OFF
    if music_is_playing then
        onlymusic:play()
    end

    -- debug message
    debugtext = string.format("START")

    --room: mainmenu, levelselect, ingame
    --levelid: when room == "ingame", the level id
    room = mainmenuString
    levelid = 0    

    setframerate = 30
    moveframe = 10
    animeframewhere = 0
    lib_tick.framerate = setframerate

    -- levelstate: 0 for waiting, 
    --1 for moving
    --2 for rewinding
    --3 for winning
    levelstate = 0

    width = IMG_WIDTH
    height = IMG_HEIGHT

    tilemap = {}
    --create player
    player = {}
    playerTrackx = {}
    playerTracky = {}

    staplayer = {}
    staplayerTrackx = {}
    staplayerTracky = {}
    --box
    boxes = {}
    boxTrackx = {}
    boxTracky = {}
    --staticbox
    stabox = {}
    staboxTrackx = {}
    staboxTracky = {}
    --magicbox
    magicbox = {}
    magicboxTrackx = {}
    magicboxTracky = {}
    --spike
    spike = {}
    --check
    check = {}

    --copy original level data
    originalplayer = deepcopy(player)
    originalboxes = deepcopy(boxes)
    originalstabox = deepcopy(stabox)
    originalmagicbox = deepcopy(magicbox)
    originalstaplayer = deepcopy(staplayer)

    itemsToDraw = {}
    itemsToDraw = {spike, player, staplayer, boxes, stabox, magicbox, check}
    itemsToDrawSprite = {imgs.spike, imgs.player, imgs.staplayer, imgs.box, imgs.stabox, imgs.magicbox, imgs.check}
end

function love.keypressed(key)
    if DEBUG and key == "0" then
        gameQuit()
    end

    if cover.timer < DISABLE_TIME then
        return
    end

    -- alter keys
    if key == "return" or key == "e" then
        key = "space"
    end
    if key == "w" then
        key = "up"
    end
    if key == "a" then
        key = "left"
    end
    if key == "s" then
        key = "down"
    end
    if key == "d" then
        key = "right"
    end
    if key == "q" then
        key = "escape"
    end

    if room == ingameString then
        -- quit to menu
        if key == "escape" then
            itemsToDraw = {spike, player, staplayer, boxes, stabox, magicbox, check}
            
            cover.timer = 0
            cover.changeroomto = levelselectString
        end

        if levelstate == 0 then
            local x = 0
            local y = 0
            if keyIsArrow(key) then
                animeframewhere = 0
                for i,row in ipairs(player) do
                    x = row[1]
                    y = row[2]
                    x = x + DIR_STR[key][1]
                    y = y + DIR_STR[key][2]
                    dx = x - row[1]
                    dy = y - row[2]
                    if (dx ~= 0 or dy ~= 0) and notWall(x, y) and isPlayerThrough(row[1], row[2], x, y) then
                        debugtext = "MOVING"
                        row[1] = x
                        row[2] = y
                        levelstate = 1
                        callMove(x,y,x+dx,y+dy)
                    end
                end
                for i,row in ipairs(staplayer) do
                    x = row[1]
                    y = row[2]
                    x = x + DIR_STR[key][1]
                    y = y + DIR_STR[key][2]
                    dx = x - row[1]
                    dy = y - row[2]
                    if (dx ~= 0 or dy ~= 0) and notWall(x, y) and isPlayerThrough(row[1], row[2], x, y) then
                        debugtext = "MOVING"
                        row[1] = x
                        row[2] = y
                        levelstate = 1
                        callMove(x,y,x+dx,y+dy)
                    end
                end
            elseif key == "z" then
                if #playerTrackx[1] > 1 then
                    debugtext = "REWINDING"
                    animeframewhere = 0
                    --player and boxes go back
                    for i,row in ipairs(player) do
                        local len = #playerTrackx[i]
                        if len > 1 then
                            row[1] = playerTrackx[i][len - 1]
                            row[2] = playerTracky[i][len - 1]
                        end
                    end
                    for i,row in ipairs(boxes) do
                        local len = #boxTrackx[i]
                        if len > 1 then
                            row[1] = boxTrackx[i][len - 1]
                            row[2] = boxTracky[i][len - 1]
                        end
                    end
                    for i,row in ipairs(magicbox) do
                        local len = #magicboxTrackx[i]
                        if len > 1 then
                            row[1] = magicboxTrackx[i][len - 1]
                            row[2] = magicboxTracky[i][len - 1]
                        end
                    end
                    levelstate = 2
                    --remove track
                    for i,row in ipairs(player) do
                        local len = #playerTrackx[i]
                        if len > 1 then
                            table.remove(playerTrackx[i], len)
                            table.remove(playerTracky[i], len)
                        end
                    end
                    for i,row in ipairs(boxes) do
                        local len = #boxTrackx[i]
                        if len > 1 then
                            table.remove(boxTrackx[i], len)
                            table.remove(boxTracky[i], len)
                        end
                    end
                    for i,row in ipairs(magicbox) do
                        local len = #magicboxTrackx[i]
                        if len > 1 then
                            table.remove(magicboxTrackx[i], len)
                            table.remove(magicboxTracky[i], len)
                        end
                    end
                end
            elseif key == "r" then
                levelreset()
                debugtext = "RESTART"
            end
        elseif levelstate == 1 or levelstate == 2 then


        elseif levelstate == 3 then
            if key == "space" or key == "escape" then
                itemsToDraw = {spike, player, staplayer, boxes, stabox, magicbox, check}
                cover.timer = 0
                cover.changeroomto = levelselectString
            end 
        elseif levelstate == 4 then
            if key == "r" then
                itemsToDraw = {spike, player, staplayer, boxes, stabox, magicbox, check}
                levelreset()
            elseif key == "z" then
                animeframewhere = 0
                debugtext = "REWINDING"
                --player and boxes go back
                for i,row in ipairs(player) do
                    local len = #playerTrackx[i]
                    if len > 1 then
                        row[1] = playerTrackx[i][len - 1]
                        row[2] = playerTracky[i][len - 1]
                    end
                end
                for i,row in ipairs(boxes) do
                    local len = #boxTrackx[i]
                    if len > 1 then
                        row[1] = boxTrackx[i][len - 1]
                        row[2] = boxTracky[i][len - 1]
                    end
                end
                for i,row in ipairs(magicbox) do
                    local len = #magicboxTrackx[i]
                    if len > 1 then
                        row[1] = magicboxTrackx[i][len - 1]
                        row[2] = magicboxTracky[i][len - 1]
                    end
                end
                levelstate = 2
                --remove track
                for i,row in ipairs(player) do
                    local len = #playerTrackx[i]
                    if len > 1 then
                        table.remove(playerTrackx[i], len)
                        table.remove(playerTracky[i], len)
                    end
                end
                for i,row in ipairs(boxes) do
                    local len = #boxTrackx[i]
                    if len > 1 then
                        table.remove(boxTrackx[i], len)
                        table.remove(boxTracky[i], len)
                    end
                end
                for i,row in ipairs(magicbox) do
                    local len = #magicboxTrackx[i]
                    if len > 1 then
                        table.remove(magicboxTrackx[i], len)
                        table.remove(magicboxTracky[i], len)
                    end
                end
            end
        end
    elseif room == mainmenuString then
        if key == "down" then
            mainMenuButtonSelect = anti_zero_mod(mainMenuButtonSelect + 1,mainMenuButtonCount)
        elseif key == "up" then
            mainMenuButtonSelect = anti_zero_mod(mainMenuButtonSelect + mainMenuButtonCount - 1, mainMenuButtonCount)
        elseif key == "escape" then
            gameQuit()
        elseif key == "space" then
            if mainMenuButtonSelect == 1 then
                local chunk = love.filesystem.load("chooselevel.lua")
                chunk()

                cover.timer = 0
                cover.changeroomto = levelselectString
            elseif mainMenuButtonSelect == 2 then
                if music_is_playing then
                    onlymusic:pause()
                    music_is_playing = false
                else
                    onlymusic:play()
                    music_is_playing = true
                end
            elseif mainMenuButtonSelect == 3 then
                gameQuit()
            end
        end
        mainMenuButtonSquare.ytarget = mainMenuButtons[mainMenuButtonSelect][2]
    elseif room == levelselectString then
        if key == "escape" then
            cover.timer = 0
            cover.changeroomto = mainmenuString
        elseif keyIsArrow(key) then
            local xtp = DIR_STR[key][1]
            local ytp = DIR_STR[key][2]
            newLevelsButtons.sqr.xtar, newLevelsButtons.sqr.ytar = newLevelsButtons:nextButton(xtp, ytp)
        elseif key == "space" then
            clear_level_data()
            levelid = newLevelsButtons.hasLevel[newLevelsButtons.sqr.ytar][newLevelsButtons.sqr.xtar]
            loadlevel = "levels/level" .. tostring(levelid) .. ".lua"
            local chunk = love.filesystem.load(loadlevel)
            chunk()
            itemsToDraw = {spike, player, staplayer, boxes, stabox, magicbox, check}

            addLastCol(player)
            addLastCol(stabox)
            addLastCol(staplayer)
            addLastCol(boxes)
            addLastCol(magicbox)

            --initialize track
            initTrack()
            
            --copy original level data
            originalplayer = deepcopy(player)
            originalstaplayer = deepcopy(staplayer)
            originalboxes = deepcopy(boxes)
            originalstabox = deepcopy(stabox)
            originalmagicbox = deepcopy(magicbox)
            levelstate = 0
            cover.timer = 0
            cover.changeroomto = ingameString
        end
    end
end

function love.draw()
    -- background
    setSomeWhite()
    love.graphics.rectangle("fill", 0, 0, windowWidth, windowHeight)

    -- debug message
    setSomeBlack()
    love.graphics.setFont(fonts.menu.debug)
    -- love.graphics.print(tostring(windowHeight))
    -- love.graphics.print(tostring(windowWidth), 0,50)
    -- love.graphics.print(love.timer.getFPS(), 0,100)
    -- love.graphics.print(tostring(itemsToDraw[1]), 0,150)
    -- love.graphics.print(tostring(player), 0,200)

    -- menu items
    if room == mainmenuString then
        love.graphics.setFont(fonts.menu.title)
        setSomeBlack()
        love.graphics.printf("RESOKOBAN", 0, 100, windowWidth, "center")
        
        mainMenuButtonSquare.y = (mainMenuButtonSquare.ytarget - mainMenuButtonSquare.y) / 15 + mainMenuButtonSquare.y
        local bY = mainMenuButtonSquare.y
        local bW = mainMenuButtonSquare.width
        local bH = mainMenuButtonSquare.height
        setSomeYellow()
        love.graphics.rectangle("fill", windowWidth / 2 - bW / 2, bY - 8, bW, bH)

        for i,b in ipairs(mainMenuButtons) do
        -- Get attributes stored for the current button
            local bY = b[2]
            local bW = b[3]
            local bH = b[4]
            local bText = b[5]

            setSomeBlack()
            love.graphics.setFont(fonts.menu.button)
            love.graphics.printf(bText, 0, bY, windowWidth, "center")
        end 

        setSomeBlack()
        if not music_is_playing then
            local squish = 30
            local sqw = 240
            love.graphics.rectangle("fill", windowWidth / 2 - sqw / 2, 450 - 8 + squish, sqw, bH - squish * 2)
        end
    elseif room == levelselectString then
        newLevelsButtons:draw()
    end
    -- level board
    if room == ingameString then
        local board_width_len = #tilemap
        local board_height_len = #tilemap[1]
        local board_width_pixel = board_width_len * width
        local board_height_pixel = board_height_len * width
        local width_scale = windowWidth / board_width_pixel * 0.8
        local height_scale = windowHeight / board_height_pixel * 0.8
        boardScale = math.min(width_scale, height_scale)
        
        local wall_left = width * boardScale
        local wall_right = wall_left + width * (board_width_len) * (boardScale)
        local wall_mid = (wall_left + wall_right) / 2
        local window_mid = windowWidth / 2
        boardX = window_mid - wall_mid

        local wall_up = height * boardScale
        local wall_down = wall_up + height * (board_height_len) * (boardScale)
        local wall_v_mid = (wall_up + wall_down) / 2
        local window_v_mid = windowHeight / 2
        boardY = window_v_mid - wall_v_mid

        --draw static
        setOriginalColor()
        if levelstate == 0 or levelstate == 3 or levelstate == 4 then
            for i,row in ipairs(tilemap) do
                for j,tile in ipairs(row) do
                    if tile == 1 then
                        curimg = imgs.wall
                        love.graphics.draw(curimg, i * width * boardScale + boardX, j * height * boardScale + boardY, 0, boardScale)
                    end
                end
            end
        
            --Draw the player
            for itemi, itm in ipairs(itemsToDraw) do
                itmSprite = itemsToDrawSprite[itemi]
                for i,row in ipairs(itm) do
                    x,y,lx,ly = row[1],row[2],row[3],row[4]
                    love.graphics.draw(itmSprite, x * width * boardScale + boardX, y * height * boardScale + boardY, 0, boardScale)
                end
            end
            if levelstate == 4 then
                setColorRed()
                love.graphics.print(debugtext,0,0,0,2)
                setOriginalColor()
            end

        --draw when move
        elseif levelstate == 1 or levelstate == 2 then
            for i,row in ipairs(tilemap) do
                for j,tile in ipairs(row) do
                    if tile == 1 then
                        curimg = imgs.wall
                        love.graphics.draw(curimg, i * width * boardScale + boardX, j * height * boardScale + boardY, 0, boardScale)
                    end
                end
            end
            

            for i,row in ipairs(spike) do
                x,y,lx,ly = row[1],row[2],row[3],row[4]
                curimg = imgs.spike
                love.graphics.draw(curimg, x * width * boardScale + boardX, y * height * boardScale + boardY, 0, boardScale)
            end


            --Draw the player moving
            for i,row in ipairs(player) do
                x,y,lx,ly = row[1],row[2],row[3],row[4]
                curimg = imgs.player
                love.graphics.draw(curimg, lx * width * boardScale + animeframewhere * (x - lx) * width * boardScale/ moveframe + boardX, 
                                        ly * height * boardScale+ animeframewhere * (y - ly) * height * boardScale/ moveframe + boardY, 0, boardScale)
            end

            for i,row in ipairs(staplayer) do
                x,y,lx,ly = row[1],row[2],row[3],row[4]
                curimg = imgs.staplayer
                love.graphics.draw(curimg, lx * width * boardScale + animeframewhere * (x - lx) * width * boardScale/ moveframe + boardX, 
                                        ly * height * boardScale+ animeframewhere * (y - ly) * height * boardScale/ moveframe + boardY, 0, boardScale)
            end

            --Draw the boxes
            for i,row in ipairs(boxes) do
                x,y,lx,ly = row[1],row[2],row[3],row[4]
                curimg = imgs.box
                love.graphics.draw(curimg, lx * width * boardScale + animeframewhere * (x - lx) * width * boardScale/ moveframe + boardX, 
                                        ly * height * boardScale+ animeframewhere * (y - ly) * height * boardScale/ moveframe + boardY, 0, boardScale)
            end

            for i,row in ipairs(stabox) do
                x,y,lx,ly = row[1],row[2],row[3],row[4]
                curimg = imgs.stabox
                love.graphics.draw(curimg, lx * width * boardScale + animeframewhere * (x - lx) * width * boardScale/ moveframe + boardX, 
                                        ly * height * boardScale+ animeframewhere * (y - ly) * height * boardScale/ moveframe + boardY, 0, boardScale)
            end

            for i,row in ipairs(magicbox) do
                x,y,lx,ly = row[1],row[2],row[3],row[4]
                curimg = imgs.magicbox
                love.graphics.draw(curimg, lx * width * boardScale + animeframewhere * (x - lx) * width * boardScale/ moveframe + boardX, 
                                        ly * height * boardScale+ animeframewhere * (y - ly) * height * boardScale/ moveframe + boardY, 0, boardScale)
            end

            --Draw checks
            for i,row in ipairs(check) do
                x,y,lx,ly = row[1],row[2],row[3],row[4]
                curimg = imgs.check
                love.graphics.draw(curimg, x * width * boardScale + boardX, y * height * boardScale + boardY, 0, boardScale)
            end

            

            -- end anime process, including: change last position
            -- add track
            -- change state
            if animeframewhere > moveframe then
                for i,row in ipairs(player) do
                    row[3], row[4] = row[1], row[2]
                    if levelstate == 1 then
                        table.insert(playerTrackx[i], row[3])
                        table.insert(playerTracky[i], row[4])
                    end
                end

                for i,row in ipairs(staplayer) do
                    row[3], row[4] = row[1], row[2]
                end

                for i,row in ipairs(boxes) do
                    row[3], row[4] = row[1], row[2]
                    if levelstate == 1 then
                        table.insert(boxTrackx[i], row[3])
                        table.insert(boxTracky[i], row[4])
                    end
                end

                for i,row in ipairs(stabox) do
                    row[3], row[4] = row[1], row[2]
                    if levelstate == 1 then
                        table.insert(staboxTrackx[i], row[3])
                        table.insert(staboxTracky[i], row[4])
                    end
                end

                for i,row in ipairs(magicbox) do
                    if levelstate == 1 then
                        if row[1] ~= row[3] or row[2] ~= row[4] then
                            table.insert(magicboxTrackx[i], row[1])
                            table.insert(magicboxTracky[i], row[2])
                        end
                    end
                    row[3], row[4] = row[1], row[2]
                    
                end
                animeframewhere = 0
                levelstate = 0

                if check_die() then
                    levelstate = 4
                    debugtext = "YOU DIED!"
                end
                
                if checkWin() then
                    levelstate = 3
                    debugtext = "YOU WIN!!"
                    itemsToDraw = {spike, player, staplayer, boxes, stabox, magicbox, check}
                    cover.timer = 0
                    cover.changeroomto = levelselectString
                end
            end
        end
    end

    love.graphics.origin()
    local tpset = 0
    if cover.timer < FADE_TIME then
        tpset = cover.timer * (255 / FADE_TIME)
    elseif cover.timer >= FADE_TIME and cover.timer < FADE_TIME + BLANK_TIME then
        tpset = 255
    elseif cover.timer >= FADE_TIME + BLANK_TIME and cover.timer < FADE_TIME * 2 + BLANK_TIME then
        tpset = (2 * FADE_TIME + BLANK_TIME - cover.timer) * (255 / FADE_TIME)
    else
        tpset = 0
    end
    setColorSimple(253,253,253,tpset)
    love.graphics.rectangle("fill", 0, 0, windowWidth, windowHeight)
end


function love.update(dt)
    cover.timer = cover.timer + dt
    if (cover.timer > FADE_TIME and cover.timer - dt < FADE_TIME) then
        room = cover.changeroomto
    end

    if room == ingameString then
        animeframewhere = animeframewhere + (dt * 100)
    end    
end



function isPlayerThrough(ox, oy, x, y)
    local tpres = tile_player_state_after_move(ox, oy, x - ox, y - oy)
    if tpres == 0 or tpres == 2 then
        return true
    else
        return false
    end
end

function callMove(x,y,nx,ny)
    dx = nx - x
    dy = ny - y
    callnext = false
    for i,row in ipairs(boxes) do
        if row[1] == x and row[2] == y then
            callnext = true
        end
    end
    for i,row in ipairs(stabox) do
        if row[1] == x and row[2] == y then
            callnext = true
        end
    end
    for i,row in ipairs(magicbox) do
        if row[1] == x and row[2] == y then
            callnext = true
        end
    end
    if callnext then
        callMove(nx,ny,nx+dx,ny+dy)
    end
    for i,row in ipairs(boxes) do
        if row[1] == x and row[2] == y then
            row[1] = nx
            row[2] = ny
        end
    end
    for i,row in ipairs(stabox) do
        if row[1] == x and row[2] == y then
            row[1] = nx
            row[2] = ny
        end
    end
    for i,row in ipairs(magicbox) do
        if row[1] == x and row[2] == y then
            row[1] = nx
            row[2] = ny
        end
    end
end

function keyIsArrow(key)
    if key == "left" then
        return true
    elseif key == "right" then
        return true
    elseif key == "up" then
        return true
    elseif key == "down" then
        return true
    end
    return false
end

function check_die()
    for i,row in ipairs(spike) do
        x,y = row[1],row[2]
        if player_in_here(x,y) or staplayer_in_here(x,y) then
            return true
        end
    end
    return false
end

function deepcopy(orig)
    local orig_type = type(orig)
    local copy
    if orig_type == 'table' then
        copy = {}
        for orig_key, orig_value in next, orig, nil do
            copy[deepcopy(orig_key)] = deepcopy(orig_value)
        end
        setmetatable(copy, deepcopy(getmetatable(orig)))
    else -- number, string, boolean, etc
        copy = orig
    end
    return copy
end

function deepcopy_to(orig_table, to_table)
    local orig_type = type(orig_table)
    if orig_type == 'table' and to_table == 'table' then
        for orig_key, orig_value in next, orig_table, nil do
            to_table[deepcopy(orig_key)] = deepcopy(orig_value)
        end
        setmetatable(to_table, deepcopy(getmetatable(orig_table)))
    end
end

function addLastCol(orig)
    local orig_type = type(orig)
    local copy
    if orig_type == 'table' then
        for i,row in ipairs(orig) do
            table.insert(row,row[1])
            table.insert(row,row[2])
        end
    else -- number, string, boolean, etc
        copy = orig
    end
    return orig
end

function levelreset()
    levelstate = 0

    player = deepcopy(originalplayer)
    staplayer = deepcopy(originalstaplayer)
    boxes = deepcopy(originalboxes)
    stabox = deepcopy(originalstabox)
    magicbox = deepcopy(originalmagicbox)
    itemsToDraw = {spike, player, staplayer, boxes, stabox, magicbox, check}

    initTrack()
end

-- initTrack: add first location to the track
function initTrack()
    playerTrackx = {}
    playerTracky = {}
    boxTrackx = {}
    boxTracky = {}
    staboxTrackx = {}
    staboxTracky = {}
    magicboxTrackx = {}
    magicboxTracky = {}
    for i,row in ipairs(player) do
        toadd = {}
        table.insert(toadd, player[i][1])
        table.insert(playerTrackx, toadd)
        toadd = {}
        table.insert(toadd, player[i][2])
        table.insert(playerTracky, toadd)
    end
    for i,row in ipairs(boxes) do
        toadd = {}
        table.insert(toadd, boxes[i][1])
        table.insert(boxTrackx, toadd)
        toadd = {}
        table.insert(toadd, boxes[i][2])
        table.insert(boxTracky, toadd)
    end
    for i,row in ipairs(stabox) do
        toadd = {}
        table.insert(toadd, stabox[i][1])
        table.insert(staboxTrackx, toadd)
        toadd = {}
        table.insert(toadd, stabox[i][2])
        table.insert(staboxTracky, toadd)
    end
    for i,row in ipairs(magicbox) do
        toadd = {}
        table.insert(toadd, magicbox[i][1])
        table.insert(magicboxTrackx, toadd)
        toadd = {}
        table.insert(toadd, magicbox[i][2])
        table.insert(magicboxTracky, toadd)
    end
end



function clear_level_data()
    table_clear(player)
    table_clear(staplayer)
    table_clear(boxes)
    table_clear(stabox)
    table_clear(magicbox)
    table_clear(check)
    table_clear(tilemap)
    table_clear(spike)
end

function table_clear(the_table)
    for k,v in pairs(the_table) do
        the_table[k] = nil
    end
end