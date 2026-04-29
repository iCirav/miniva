pico-8 cartridge // http://www.pico-8.com
version 16
__lua__

function _init()
    p = {x = 30, y = 30}
end

function _update()
    if btn(1) then 
        print("Button 1 pressed",30,30,7)
        p.x += 1 
    end
    if btn(0) then p.x -= 1 end
    if btn(3) then p.y += 1 end
    if btn(2) then p.y -= 1 end
    if btn(4) then print("Button 4 pressed",0,0) end
    if btn(5) then print("Button 5 pressed",0,10) end

end

function _draw()
    cls()
    circ(p.x,p.y,4,5)
    
end