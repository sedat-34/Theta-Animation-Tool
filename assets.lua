--[[
An Asset() is an Object with a name, an array of animations, an x and y position, a set of offsets 
for its animations and a boolean determining whether it is currently drawn.

The animatios are passed as such:

animationArray = {
    [1] = {"animationName", animationLength, animationFramerate}
}

Upon creation, the Asset object turns this array intoa 3D array with ImageData it can use by scouring in

    sprites/animationName/1.png, sprites/animationName/2.png

and so on.

The frame images MUST be named 1 through the number of frames and have a .png extension. For example animations, check the "sprites/" folder

Asset:setAnimation(number) sets the Object's animation to the given number. This function only accepts the number the animation
is indexed in, not the name of the animation.

Asset:setFrame(number) sets the animation's current frame to the set number.
This will pause the animation, and you must manually reactivate it with Asset.isactive = true later on.

Asset.isactive is the boolean storing whether or not the asset is currently in this animated scene.
It's directly used to check whether or not to update

If something is stored offscreen, you can 
disable either Asset.isactive or Asset.drawn (bool determining whether the asset is drawn next frame)

But not both at the same time, or else the camera does not move the object even if it's part of Drawables.

]]

Asset = Object:extend()

function Asset:new(name, frames, x, y, offsets, drawn)

    self.x = x
    self.y = y

    self.name = name
    self.animations = {}
    self.fps = {}
    self.maxframecounts = {}
    self.frames = {}
    
    for i = 1, #frames do
        self.frames[i] = {}
        for j = 1, frames[i][2] do
            self.frames[i][j] = love.graphics.newImage("sprites/"..frames[i][1].."/"..j..".png")
            --print("sprites/"..frames[i][1].."/"..j..".png")
        end
        self.maxframecounts[i] = frames[i][2]
        self.fps[i] = frames[i][3]
    end

    self.offsets = offsets

    self.currentanimation = 1
    self.currentframecount = 1

    self.isactive = true

    self.drawn = drawn

end

function Asset:draw()
    if self.drawn then love.graphics.draw(self.currentframe, self.x+self.offsets[self.currentanimation][1], self.y+self.offsets[self.currentanimation][2], 0, 2, 2) end
end

function Asset:update(dt)
    self:animate(dt)
end

function Asset:animate(dt)
    if self.isactive then
        self.currentframecount = self.currentframecount + dt*self.fps[self.currentanimation]

        local fcheck = math.floor(self.currentframecount)
        if fcheck > self.maxframecounts[self.currentanimation] then
            self.currentframecount = 1
        end
        self.currentframe = self.frames[self.currentanimation][math.floor(self.currentframecount)]
    end
end

function Asset:setAnimation(num)
    self.currentanimation = num
    self.currentframe = self.frames[num][1]
end

function Asset:setFrame(num)
    self.isactive = false
    self.currentframecount = num
    self.currentframe = self.frames[self.currentanimation][num]
end