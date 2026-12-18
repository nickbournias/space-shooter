
function _init()
    player = {
        x = 64,
        y = 116,
        speed = 2
    }

    bullets = {}
end

function _update()
    -- player movement
    if btn(0) then
        player.x -= player.speed
    end

    if btn(1) then
        player.x += player.speed
    end

    -- screen boundaries
    player.x = mid(4, player.x, 123)

    -- shooting
    if btnp(4) or btnp(5) then
        add(bullets, {
            x = player.x,
            y = player.y - 5
        })
    end

    -- bullet movement
    for b in all(bullets) do
        b.y -= 4

        if b.y < 0 then
            del(bullets, b)
        end
    end
end

function _draw()
    cls(0)

    -- player spaceship
    line(player.x, player.y - 4,
         player.x - 4, player.y + 4, 7)

    line(player.x, player.y - 4,
         player.x + 4, player.y + 4, 7)

    line(player.x - 4, player.y + 4,
         player.x + 4, player.y + 4, 7)

    -- bullets
    for b in all(bullets) do
        rectfill(b.x, b.y,
                 b.x, b.y + 3, 10)
    end

    print("space shooter", 2, 2, 6)
end
