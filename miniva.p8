pico-8 cartridge // http://www.pico-8.com
version 16
__lua__

function _init()
    p = {x = 30, y = 30}
end

function _update()
    if btn(1) then p.x += 1 end
    if btn(0) then p.x -= 1 end
    if btn(4) then p.y -= 1 end
    --if btn(2) then p.y -= 1 end


end

function _draw()
    cls()
    circ(p.x,p.y,4,5)
    
end