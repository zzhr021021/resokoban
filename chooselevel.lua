-- savedata
solved_maps = {1,2,3}

-- level buttons 
newLevelsButtons = {}
-- to which level
newLevelsButtons.hasLevel = {
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,502,0,0,0},
    {0,0,0,0,501,0,0,0},
    {0,0,0,402,401,403,0,0},
    {0,0,0,0,302,303,0,0},
    {0,0,0,0,301,0,0,0},
    {0,0,0,0,205,0,0,0},
    {0,0,0,207,206,0,0,0},
    {0,0,0,203,201,204,0,0},
    {0,0,0,0,202,0,0,0},
    {0,0,0,0,104,0,0,0},
    {0,0,0,102,103,0,0,0},
    {0,0,0,101,0,0,0,0},
}
newLevelsButtons.isSolved = {
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,0,0,0,0},
}
newLevelsButtons.color = {
    {0,0,0,0,0,0,0,0},
    {0,0,0,0,6,0,0,0},
    {0,0,0,0,6,0,0,0},
    {0,0,0,5,5,5,0,0},
    {0,0,0,4,4,4,0,0},
    {0,0,0,4,4,4,0,0},
    {0,0,0,0,2,0,0,0},
    {0,0,0,2,2,0,0,0},
    {0,0,0,2,2,2,0,0},
    {0,0,0,0,2,0,0,0},
    {0,0,0,1,1,0,0,0},
    {0,0,0,1,1,0,0,0},
    {0,0,0,1,1,0,0,0},
}

newLevelsButtons.sqr = {}
newLevelsButtons.sqr.xtar = 4
newLevelsButtons.sqr.ytar = 13
newLevelsButtons.sqr.xcur = 4
newLevelsButtons.sqr.ycur = 13

function newLevelsButtons:draw()
    local bsize = 70
    local selectx = 1

    local left_margin = bsize
    local right_margin = bsize * #self.hasLevel[1] + bsize
    local up_margin = bsize
    local down_margin = bsize * #self.hasLevel + bsize
    local l_r_center = (left_margin + right_margin) / 2
    local u_d_center = (up_margin + down_margin) / 2


    local offx = window_width_center - l_r_center
    local offy = window_height_center - u_d_center

    self.sqr.xcur = self.sqr.xcur + (self.sqr.xtar - self.sqr.xcur) / 10
    self.sqr.ycur = self.sqr.ycur + (self.sqr.ytar - self.sqr.ycur) / 10

    local yellowbuttonx = offx + self.sqr.xcur * bsize
    local yellowbuttony = offy + self.sqr.ycur * bsize
    love.graphics.translate(-yellowbuttonx - bsize / 2 + window_width_center, -yellowbuttony - bsize / 2 + window_height_center)

    for j = 1,#self.hasLevel,1 do
        for i = 1,#self.hasLevel[1],1 do
            if self.hasLevel[j][i] > 0 then
                local bcolor = self.color[j][i]
                if bcolor == 1 then
                    setSomeGrey()
                elseif bcolor == 2 then
                    setSomeRed()
                elseif bcolor == 3 then
                    setSomeGreen()
                elseif bcolor == 4 then
                    setSomeBlue()
                elseif bcolor == 5 then
                    setSomePurple()
                elseif bcolor == 6 then
                    setSomeBrown()
                end
                love.graphics.rectangle("fill", offx + i * bsize, offy + j * bsize, bsize, bsize)
            end
        end
    end

    setSomeYellow()
    love.graphics.rectangle("fill", offx + self.sqr.xcur * bsize, offy + self.sqr.ycur * bsize, bsize, bsize)

    for j = 1,#self.hasLevel,1 do
        for i = 1,#self.hasLevel[1],1 do
            if self.hasLevel[j][i] > 0 then
                setSomeBlack()
                love.graphics.printf(tostring(self.hasLevel[j][i]), offx + i * bsize, offy + j * bsize + 4, bsize, "center")
            end
        end
    end
    love.graphics.translate(0,0)
end

function newLevelsButtons:nextButton(xdir, ydir)
    local xlen = #self.hasLevel[1]
    local ylen = #self.hasLevel
    local xret = self.sqr.xtar
    local yret = self.sqr.ytar
    while true do
        xret = xret + xdir
        yret = yret + ydir
        xret = anti_zero_mod(xret, xlen)
        yret = anti_zero_mod(yret, ylen)
        if self.hasLevel[yret][xret] > 0 then
            break
        end
    end
    return xret, yret
end