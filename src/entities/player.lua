player = entity:new({
    type = "player",
    x = 64,
    y = 64,
    r = 3,
    spd = 1,
})

function player:init()
    
end

function player:update()
    self.vx = 0
    self.vy = 0

    if btn(0) then self.vx = -self.spd end
    if btn(1) then self.vx = self.spd end
    if btn(2) then self.vy = -self.spd end
    if btn(3) then self.vy = self.spd end

    self:move()
end

function player:draw()
    circfill(self.x,self.y,self.r, 7)
end