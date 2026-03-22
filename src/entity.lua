entity = object:new({
    pool = {},

    type = "entity",

    x = 0,
    y = 0,

    vx = 0,
    vy = 0,

    new = function (self, table)
        local new_entity = self:constructor(table)
        new_entity:init()
        add(self.pool, new_entity)
        return new_entity
    end,

    move = function(self)
        self.x += self.vx
        self.y += self.vy
    end
})