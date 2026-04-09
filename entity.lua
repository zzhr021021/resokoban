--! file: entity.lua
Entity = Object:extend()

function Entity:new(x, y, image_path)
    self.x = x
    self.y = y
    self.image = love.graphics.newImage(image_path)
    self.width = self.image:getWidth()
    self.height = self.image:getHeight()

---- ADD THIS
    self.last = {}
    self.last.x = self.x    
    self.last.y = self.y
-------------
end

-- I have a habit of passing dt regardless of if we need it.
---- ADD THIS
function Entity:update(dt)
    -- Set the current position to be the previous position
    self.last.x = self.x
    self.last.y = self.y
end

function Entity:draw()
    love.graphics.draw(self.image, self.x, self.y)
end

function Entity:resolveCollision(e)
    if self:checkCollision(e) then
        -- Reset the position.
        self.x = self.last.x
        self.y = self.last.y
    end
end

function Entity:checkCollision(e)
    -- e will be the other entity with which we check if there is collision.
    -- This is the final compact version from chapter 13
    return self.x + self.width > e.x
    and self.x < e.x + e.width
    and self.y + self.height > e.y
    and self.y < e.y + e.height
end