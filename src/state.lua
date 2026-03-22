state = {
    current = nil,
    states = {} -- directory of available states
}

-- register a new state
function state.register(name, table)
    state.states[name] = table
end

-- switch states
function state.switch(name)
    state.current = state.states[name]
    if state.current and state.current.init then
        state.current:init()
    end
end

function state.update()
    if state.current and state.current.update then
        state.current:update()
    end
end

function state.draw()
    if state.current and state.current.draw then
        state.current:draw()
    end
end