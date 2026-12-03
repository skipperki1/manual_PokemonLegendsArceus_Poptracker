-- put logic functions here using the Lua API: https://github.com/black-sliver/PopTracker/blob/master/doc/PACKS.md#lua-interface
-- don't be afraid to use custom logic functions. it will make many things a lot easier to maintain, for example by adding logging.
-- to see how this function gets called, check: locations/locations.json
-- example:
function has_more_then_n_consumable(n)
    local count = Tracker:ProviderCountForCode('consumable')
    local val = (count > tonumber(n))
    if ENABLE_DEBUG_LOG then
        print(string.format("called has_more_then_n_consumable: count: %s, n: %s, val: %s", count, n, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end

-- returns if enough Progressive Pokeballs have been collected to meet or exceed the number variable
function ProgBalls(num)
    local count = Tracker:FindObjectForCode('Pokeball').CurrentStage + Tracker:FindObjectForCode('Heavyball').CurrentStage + Tracker:FindObjectForCode('Featherball').CurrentStage
    local val = (count >= tonumber(num))
    if ENABLE_DEBUG_LOG then
        print(string.format("called ProgBalls: count: %s, num: %s, val: %s", count, num, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end

-- returns if any cakes in the variable list have been received
function Cakes(a,b,c,d,e)
    local CakeList = {
        ["M"] = Tracker:FindObjectForCode('MushCake').Active,
        ["H"] = Tracker:FindObjectForCode('HoneyCake').Active,
        ["G"] = Tracker:FindObjectForCode('GrainCake').Active,
        ["B"] = Tracker:FindObjectForCode('BeanCake').Active,
        ["S"] = Tracker:FindObjectForCode('SaltCake').Active,
        ["0"] = false
    }
    local val = (CakeList[a] or CakeList[b] or CakeList[c] or CakeList[d] or CakeList[e])
        if ENABLE_DEBUG_LOG then
        print(string.format("called Cakes: a: %s, b: %s, c: %s, d: %s, e: %s, val: %s", a, b, c, d, e, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end


-- All functions below are to mimic the regions in the APWorld
function rate1()
    local count = Tracker:FindObjectForCode('Pokeball').CurrentStage + Tracker:FindObjectForCode('Heavyball').CurrentStage + Tracker:FindObjectForCode('Featherball').CurrentStage
    local val = (count > tonumber(1))
    if ENABLE_DEBUG_LOG then
        print(string.format("called rate1: count: %s, val: %s", count, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end

function rate2()
    local count = Tracker:FindObjectForCode('Pokeball').CurrentStage + Tracker:FindObjectForCode('Heavyball').CurrentStage + Tracker:FindObjectForCode('Featherball').CurrentStage
    local val = (count > tonumber(1))
    if ENABLE_DEBUG_LOG then
        print(string.format("called rate2: count: %s, val: %s", count, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end

function rate3()
    local count = Tracker:FindObjectForCode('Pokeball').CurrentStage + Tracker:FindObjectForCode('Heavyball').CurrentStage + Tracker:FindObjectForCode('Featherball').CurrentStage
    local val = (count > tonumber(2))
    if ENABLE_DEBUG_LOG then
        print(string.format("called rate3: count: %s, val: %s", count, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end

function rate4()
    local count = Tracker:FindObjectForCode('Pokeball').CurrentStage + Tracker:FindObjectForCode('Heavyball').CurrentStage + Tracker:FindObjectForCode('Featherball').CurrentStage
    local val = (count > tonumber(6))
    if ENABLE_DEBUG_LOG then
        print(string.format("called rate4: count: %s, val: %s", count, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end

function rate1A()
    local count = Tracker:FindObjectForCode('Pokeball').CurrentStage + Tracker:FindObjectForCode('Heavyball').CurrentStage + Tracker:FindObjectForCode('Featherball').CurrentStage
    local val = (count > tonumber(2))
    if ENABLE_DEBUG_LOG then
        print(string.format("called rate1A: count: %s, val: %s", count, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end

function rate5()
    local count = Tracker:FindObjectForCode('Pokeball').CurrentStage + Tracker:FindObjectForCode('Heavyball').CurrentStage + Tracker:FindObjectForCode('Featherball').CurrentStage
    local val = (count > tonumber(8) and Tracker:FindObjectForCode('Food').CurrentStage > 0 and Tracker:FindObjectForCode('Stun').CurrentStage > 0)
    if ENABLE_DEBUG_LOG then
        print(string.format("called rate5: count: %s, val: %s", count, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end

function rate2A()
    local count = Tracker:FindObjectForCode('Pokeball').CurrentStage + Tracker:FindObjectForCode('Heavyball').CurrentStage + Tracker:FindObjectForCode('Featherball').CurrentStage
    local val = (count > tonumber(1) and Tracker:FindObjectForCode('Stun').CurrentStage > 0)
    if ENABLE_DEBUG_LOG then
        print(string.format("called rate2A: count: %s, val: %s", count, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end

function rate3A()
    local count = Tracker:FindObjectForCode('Pokeball').CurrentStage + Tracker:FindObjectForCode('Heavyball').CurrentStage + Tracker:FindObjectForCode('Featherball').CurrentStage
    local val = (count > tonumber(2) and Tracker:FindObjectForCode('Stun').CurrentStage > 0)
    if ENABLE_DEBUG_LOG then
        print(string.format("called rate3A: count: %s, val: %s", count, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end

function rate4A()
    local count = Tracker:FindObjectForCode('Pokeball').CurrentStage + Tracker:FindObjectForCode('Heavyball').CurrentStage + Tracker:FindObjectForCode('Featherball').CurrentStage
    local val = (count > tonumber(6) and Tracker:FindObjectForCode('Stun').CurrentStage > 1)
    if ENABLE_DEBUG_LOG then
        print(string.format("called rate4A: count: %s, val: %s", count, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end

function rate5A()
    local count = Tracker:FindObjectForCode('Pokeball').CurrentStage + Tracker:FindObjectForCode('Heavyball').CurrentStage + Tracker:FindObjectForCode('Featherball').CurrentStage
    local val = (count > tonumber(8) and Tracker:FindObjectForCode('Food').CurrentStage > 0 and Tracker:FindObjectForCode('Stun').CurrentStage > 1)
    if ENABLE_DEBUG_LOG then
        print(string.format("called rate5A: count: %s, val: %s", count, val))
    end
    if val then
        return 1 -- 1 => access is in logic
    end
    return 0 -- 0 => no access
end
