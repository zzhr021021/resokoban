-- some good function
function setColor(r,g,b,alp)
    love.graphics.setColor(r,g,b,alp) 
end

function setColorSimple(r,g,b,alp)
    setColor(r / 255, g / 255, b / 255, alp / 255)    
end

function setOriginalColor()
    setColor(1,1,1,1)
end



-- some half-good function
function originalColor()
    setColor(1,1,1,1)
end

function originalYellow()
    setColor(10,10,0,1)
end

function setColorWhite()
    setColor(1,1,1,1)
end

function setColorBlack()
    setColor(0,0,0,1)
end

function setColorRed()
    setColor(1,0,0,1)
end

-- some function only in this project
function setSomeBlack()
    setColorSimple(63,63,63,255)
end

function setSomeWhite()
    setColorSimple(253,253,253,255)
end

function setSomeYellow()
    setColorSimple(231,151,48,240)
end

function setSomeRed()
    setColorSimple(255,115,115,255)
end

function setSomeGreen()
    setColorSimple(122,209,119,255)
end

function setSomeGrey()
    setColorSimple(144,144,144,255)
end

function setSomeBlue()
    setColorSimple(98,199,227,255)
end

function setSomePurple()
    setColorSimple(200,100,255,255)
end

function setSomeBrown()
    setColorSimple(181,101,29,255)
end