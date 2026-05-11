pico-8 cartridge // http://www.pico-8.com
version 16
__lua__

function _init()
    player = {x = 30, y = 30}
    orbit = {angle=0, dist=16, spr=2}
end

function _update()
    if btn(0) then player.x -= 1 end --left
    if btn(1) then player.x += 1 end --right
    if btn(2) then player.y -= 1 end --up
    if btn(3) then player.y += 1 end --down

    -- update orbit angle
    orbit.angle += 0.02 --speed of orbit
    -- calculate orbit position
    orbit.x = player.x + cos(orbit.angle) * orbit.dist
    orbit.y = player.y + sin(orbit.angle) * orbit.dist
    
end

function _draw()
    cls()
    circ(player.x,player.y,4,5) -- draw player
    circ(orbit.x,orbit.y,2,7) -- draw orbiting object

end