function _init()
    state.register("game", game)
    state.switch("game") -- for now, switch immediately to 'game'
    game:init()
end

function _update()
    state.update()
    game:update()
end

function _draw()
    state.draw()
    game:draw()
end