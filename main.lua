flux = require "flux"
tick = require "tick"
Object = require "classic"
require "assets"
require "textbox"
require "camera"

love.graphics.setDefaultFilter("nearest")

local FONT = love.graphics.newFont("fonts/font.ttf")
love.graphics.setFont(FONT)

local Susie
local Ralsei
--local Jockington
local Berdly
local LibraryTables
local Texty
local Fountain

local Cammy = Camera()

local backgroundImages = {
    ["castleTown"] = love.graphics.newImage("sprites/bg.png"),
    ["libraryComputer"] = love.graphics.newImage("sprites/libraryComputer.png"),
    ["libraryRegular"] = love.graphics.newImage("sprites/libraryRegular.png"),
    ["school"] = love.graphics.newImage("sprites/school.png"),
    ["hometownLibrarby"] = love.graphics.newImage("sprites/hometownLibrarby.png"),
    ["hometownSchool"] = love.graphics.newImage("sprites/hometownSchool.png"),
}

local currentBackground = "libraryComputer"

BackgroundPos = {
    x = 0,
    y = 0,
    size = 2
}

local eventno = 0

function love.load()

    love.window.setMode(640, 480)

    local susieAnims = {
        [1] = {"susieWalkUp", 4, 4},
        [2] = {"susieWalkDown", 4, 4},
        [3] = {"susieWalkLeft", 4, 4},
        [4] = {"susieWalkRight", 4, 4},
        [5] = {"susieDisinterested", 1, 1},
        [6] = {"susieShocked", 1, 1},
        [7] = {"susieHoldPaper", 1, 1},
    }

    local susieOffsets = {
        [1] = {0, -2},
        [2] = {0, 0},
        [3] = {0, 0},
        [4] = {0, 0},
        [5] = {-14, -2},
        [6] = {-20, 0},
        [7] = {0, 0},
    }

    local ralseiAnims = {
        [1] = {"ralseiWalkUp", 4, 4},
        [2] = {"ralseiWalkDown", 4, 4},
        [3] = {"ralseiWalkLeft", 4, 4},
        [4] = {"ralseiWalkRight", 4, 4},
        [5] = {"ralseiShocked", 1, 1},
        [6] = {"ralseiWait", 1, 1},
        [7] = {"ralseiWait2", 1, 1},
    }

    local ralseiOffsets = {
        [1] = {0, 0},
        [2] = {0, 0},
        [3] = {0, 0},
        [4] = {0, 0},
        [5] = {-10, 0},
        [6] = {0, 0},
        [7] = {0, 0}
    }

    --[[local jockingtonAnims = {
        [1] = {"jockingtonStill", 1, 1}
        [2] = {"jockingtonTalk", 2, 2}
    }]]

    --[[local jockingtonOffsets = {
        [1] = {0, 0}
        [2] = {0, 0}
    }]]
    
    local berdlyAnims = {
        [1] = {"berdlyNerding", 1, 1},
        [2] = {"berdlyWalkDown", 4, 4},
    }
    
    local berdlyOffsets = {
        [1] = {0, 0},
        [2] = {0, 0},
    }

    local tableAnim = {
        [1] = {"LibraryTables", 1, 1}
    }

    local tableOffset = {
        [1] = {0, 0}
    }

    local fountainAnims = {

        [1] = {"bgFountain", 3, 3}
    }

    local fountainOffsets = {
        [1] = {0, 0}
    }

    local headImages = {
        ["susieDefault"] = love.graphics.newImage("sprites/textBox/susieDefault.png"),
        ["susieRead"] = love.graphics.newImage("sprites/textBox/susieRead.png"),
        ["susieShocked"] = love.graphics.newImage("sprites/textBox/susieShocked.png"),
        ["susieWTF"] = love.graphics.newImage("sprites/textBox/susieWTF.png"),
        ["susieLame"] = love.graphics.newImage("sprites/textBox/susieLame.png"),
        ["ralseiDefault"] = love.graphics.newImage("sprites/textBox/ralseiDefault.png"),
        ["ralseiSecretive"] = love.graphics.newImage("sprites/textBox/ralseiSecretive.png"),
        ["ralseiUnsure"] = love.graphics.newImage("sprites/textBox/ralseiUnsure.png"),
        ["ralseiNerd"] = love.graphics.newImage("sprites/textBox/ralseiNerd.png"),
    }

    local snds = {
        ["susie"] = "sounds/snd_txtsus.wav",
        ["ralsei"] = "sounds/snd_txtral.wav",
        --["berdly"] = "sounds/snd_txtber.wav"
        ["piano"] = "sounds/snd_text.wav",
    }

    Susie = Asset("Susie", susieAnims, 120, 200, susieOffsets, true)
    Ralsei = Asset("Ralsei", ralseiAnims, 440, 248, ralseiOffsets, false)
    Berdly = Asset("Berdly", berdlyAnims, 300, 140, berdlyOffsets, true)
    --Jockington = Asset("Jockington", jockingtonAnims, 0, 0, jockingtonOffsets, false)
    LibraryTables = Asset("Library Tables", tableAnim, 148, 178, tableOffset, true)

    Fountain = Asset("Fountain", fountainAnims, 296, 0, fountainOffsets, false)

    Fountain:setAnimation(1)

    Susie:setAnimation(4)
    Susie:setFrame(1)
    Susie.isactive = false

    Ralsei:setAnimation(3)
    Ralsei:setFrame(1)
    Ralsei.isactive = false

    Berdly:setAnimation(2)
    Berdly:setFrame(1)
    Berdly.isactive = false

    Texty = Textbox(headImages, 70, 400, snds)
    Texty:setHeadImage("susieWTF")

    Drawables = {
        Susie,
        Ralsei,
        Fountain,
        Berdly,
        --Jockington
        LibraryTables
    }

    Cammy:setFocus(Susie)
    Cammy:setAnimation(PromoAnim)

end

function love.keypressed(key)

    if key == "z" then
        PromoAnim()
    end

end

function love.draw()
    love.graphics.draw(backgroundImages[currentBackground], BackgroundPos.x, BackgroundPos.y, 0, BackgroundPos.size, BackgroundPos.size)

    for i = 1, #Drawables do
        Drawables[i]:draw()
    end

    Texty:draw()

    local fps = love.timer.getFPS()
    if fps then
        love.graphics.printf("FPS: "..fps, 0, 0, 100, "left")
    end

end

function love.update(dt)
    flux.update(dt)
    for i = 1, #Drawables do
        Drawables[i]:update(dt)
    end
    Texty:update(dt)
    tick.update(dt)

    --The following sort rearranges the Drawables array such that Asset()s at the bottom are drawn on top.

    table.sort(Drawables, function(a, b)
        return a.y < b.y
    end)
end

--Custom animation logic can go here!
function PromoAnim()

    eventno = eventno + 1

    if eventno == 1 then
        Susie:setAnimation(4)
        Susie:setFrame(3)
        Texty.display = true
        Texty:setSound("susie")
        Texty:setString("UGH! I can't animate for my life!")
        tick.delay( function () PromoAnim() end, 2)
    elseif eventno == 2 then
        Texty:setString("All that work and {r}this{w} is all I've got to show for it!")
        --tick.delay( function () PromoAnim() end, 3)
    elseif eventno == 3 then
        Berdly:setAnimation(1)
        Texty:setHeadImage("none")
        Texty:setSound("piano")
        Texty:setString("Oh, naive Susan! Has no one told you to {y}start small{w}?")
        tick.delay( function () PromoAnim() end, 3)
    elseif eventno == 4 then
        Texty:setString("You should {y}improve your skills{w} by {y}doing things right{w}!")
        tick.delay( function () PromoAnim() end, 3)
    elseif eventno == 5 then
        Berdly:setAnimation(2)
        Texty:setSound("susie")
        Texty:setHeadImage("susieLame")
        Texty:setString("Well, I just want it {g}done fast{w}. I don't take this that seriously.")
        tick.delay( function () PromoAnim() end, 3)
    elseif eventno == 6 then
        Texty.display = false
        Susie:setAnimation(2)
        Susie.isactive = true
        flux.to(Susie, 1, {y = 300}):ease("linear"):oncomplete(PromoAnim)
    elseif eventno == 7 then
        Susie:setAnimation(4)
        flux.to(Susie, 2, {x = 300}):ease("linear"):oncomplete(PromoAnim)
    elseif eventno == 8 then 
        Susie:setAnimation(2)
        flux.to(Susie, 2, {y = 500}):ease("linear"):oncomplete(PromoAnim)
    elseif eventno == 9 then
        Berdly.drawn = false
        Berdly.isactive = false
        LibraryTables.drawn = false
        LibraryTables.isactive = false
        currentBackground = "libraryRegular"
        Susie.x = 300
        Susie.y = 100
        Texty.display = true
        Texty:setHeadImage("susieRead")
        Texty:setString("Maybe someone else can help me?")
        flux.to(Susie, 4, {y = 500}):ease("linear"):oncomplete(PromoAnim)
    elseif eventno == 10 then
        Texty.display = false
        currentBackground = "hometownLibrarby"
        BackgroundPos.x = -2000
        Susie.x = 130
        Susie.y = 150
        flux.to(Susie, 0.5, {y = 175}):ease("linear"):oncomplete(PromoAnim)
    elseif eventno == 11 then
        Susie:setAnimation(4)
        Susie.isactive = true
        flux.to(Susie, 2, {x = 240}):ease("linear"):oncomplete(PromoAnim)
    elseif eventno == 12 then
        Susie:setFrame(3)
        Texty.display = true
        Texty:setHeadImage("none")
        Texty:setSound("piano")
        Texty:setString("Whoa Susie, you seem; seem up-set.")
        tick.delay(function () Texty:setString("And that's no; good, so. What's is wrong?") end, 2):after(function () PromoAnim() end, 2)
    elseif eventno == 13 then
        Texty:setHeadImage("susieLame")
        Texty:setSound("susie")
        Texty:setString("It's not important. I just need to get this animation done for my project.")
        tick.delay( function () PromoAnim() end, 4)
    elseif eventno == 14 then
        Texty:setHeadImage("none")
        Texty:setSound("piano")
        Texty:setString("Then {r}the ta{w}, talk with; expert. Talk with an {g}expert{w}, {m}Susie{w}!")
        tick.delay( function () PromoAnim() end, 4)
    elseif eventno == 15 then 
        Texty:setHeadImage("susieRead")
        Texty:setSound("susie")
        Texty:setString("I, uh... Sure. Whatever that means.")
        tick.delay( function () PromoAnim() end, 2)
    elseif eventno == 16 then
        Texty.display = false
        Susie.isactive = true
        Susie:setAnimation(2)
        flux.to(Susie, 2, {y = 310}):ease("linear"):oncomplete(PromoAnim)
    elseif eventno == 17 then
        Susie:setAnimation(4)
        flux.to(Susie, 1, {x = 320}):ease("linear"):oncomplete(PromoAnim)
    elseif eventno == 18 then
        Cammy:move(-120, 0, 2)
    elseif eventno == 19 then
        flux.to(Susie, 2, {x = 640}):ease("linear"):oncomplete(PromoAnim)
    elseif eventno == 20 then
        Susie.x = 0
        currentBackground = "hometownSchool"
        BackgroundPos.x = 0
        BackgroundPos.y = -280
        flux.to(Susie, 2, {x = 320}):ease("linear"):oncomplete(PromoAnim)
    elseif eventno == 21 then
        Cammy:move(-420, 0, 2)
    elseif eventno == 22 then
        Susie:setAnimation(1)
        flux.to(Susie, 2, {y = 58}):ease("linear"):oncomplete(PromoAnim)
    elseif eventno == 23 then
        Susie.drawn = false
        Texty.display = true
        Texty:setHeadImage("none")
        Texty:setSound("piano")
        Texty:setString("Susie, with no clue on what to do, decides to ask {g}Ralsei{w}.")
        Cammy:move(0, 220, 3)
    elseif eventno == 24 then
        Texty.display = false
        Susie.drawn = true
        currentBackground = "school"
        BackgroundPos.x = -520
        BackgroundPos.y = -1018
        print("Background y = "..BackgroundPos.y)
        Susie.x = 346
        Susie.y = 394
        flux.to(Susie, 1, {y = 197}):ease("linear"):oncomplete(PromoAnim)
    elseif eventno == 25 then
        Cammy:move(0, 718, 3)
    elseif eventno == 26 then
        flux.to(Susie, 1, {y = 0}):ease("linear"):oncomplete(PromoAnim)
    elseif eventno == 27 then
        Susie.drawn = false
        Texty.display = true
        Texty:setString("I am not an animator so excuse my horrible cut to the dark world.")
        tick.delay (function () PromoAnim() end, 3)
    --elseif eventno == 28 then
        Texty:setString("\"Oooh he's messing his demo up!\" \nNo, I'm not an {g}expert{w} of {c}animation{w}. \nI promise {r}YOU{w} could animate that.")
        tick.delay (function () PromoAnim() end, 5)
    elseif eventno == 29 then
        currentBackground = "castleTown"
        BackgroundPos.x = 0
        BackgroundPos.y = 0
        BackgroundPos.size = 1
        Susie.drawn = true
        Ralsei.drawn = true
        Fountain.drawn = true
        Susie.isactive = false
        Susie:setAnimation(4)
        Susie.y = Ralsei.y - 11
        Susie.x = 640 - (Ralsei.x + 30)
        Texty:setHeadImage("ralseiUnsure")
        Texty:setSound("ralsei")
        Texty:setString("{m}Susie{w}, you seem upset. What's the matter?")
    end

end