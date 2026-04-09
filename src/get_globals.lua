-- Images for everything
imgs = {}
imgs.player = love.graphics.newImage("sprites/s64/player.png")
imgs.staplayer = love.graphics.newImage("sprites/s64/staplayer.png")
imgs.box = love.graphics.newImage("sprites/s64/box1.png")
imgs.stabox = love.graphics.newImage("sprites/s64/staticbox.png")
imgs.magicbox = love.graphics.newImage("sprites/s64/magicbox.png")
imgs.check = love.graphics.newImage("sprites/s64/check.png")
imgs.wall = love.graphics.newImage("sprites/s64/wall.png")
imgs.floor = love.graphics.newImage("sprites/floor.png")

imgs.spike = love.graphics.newImage("sprites/s64/spike.png")
imgs.unspike = love.graphics.newImage("sprites/unspike.png")

-- Fonts used
fonts = {}
fonts.menu = {}
fonts.menu.title = love.graphics.newFont("fonts/russoone/RussoOne-Regular.ttf", 146)
fonts.menu.button = love.graphics.newFont("fonts/russoone/RussoOne-Regular.ttf", 48)
fonts.menu.debug = love.graphics.newFont("fonts/russoone/RussoOne-Regular.ttf", 20)

function get_globals_func()
    
end