-- game state
game = {
    entities = {}
}


function game:init()
    -- runs once when state switches to "game"
    add(self.entities, player)
end

function game:update()
    -- runs every frame
    for e in all(self.entities) do e:update() end
end

function game:draw()
    cls()
    for e in all(self.entities) do e:draw() end
end