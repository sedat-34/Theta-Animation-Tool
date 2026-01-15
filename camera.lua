--The Camera object is a simple Object allowing for the movement of every object except for the one it's focused on.
--So basically it handles 100s of flux commands so you don't.
--This currently does not have the functionality to dynamically track the position of the focused character in order to move everything else.
--And that's not a feature I plan on implementing.
--Also at the end of camera:move, the current defined animation advances, so make sure to define it with Camera:setAnimation

Camera = Object:extend()

function Camera:new()
    self.focus = nil
    self.animfunc = nil
end

function Camera:setFocus(Asset)
    --You can set this to nil if you want to move everything.
    self.focus = Asset
end

function Camera:setAnimation(func)
    self.animfunc = func
end

function Camera:move(x, y, t)

    for i = 1, #Drawables do
        if Drawables[i] ~= self.focus and (Drawables[i].drawn or self.isactive) then
            flux.to(Drawables[i], t, {x = Drawables[i].x + x, y = Drawables[i].y + y}):ease("linear")
        end
    end
    flux.to(BackgroundPos, t, {x = BackgroundPos.x + x, y = BackgroundPos.y + y}):ease("linear"):oncomplete(self.animfunc)
    
end