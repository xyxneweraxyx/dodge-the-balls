-- SERVICES & REQUIRES
local sss = game:GetService("ServerScriptService")
local eventHandler = require(sss.eventHandler)

-- GAME USAGE

-- FUNCTIONS

-- RUNTIME

task.wait(5)

local eventChosen = eventHandler.pickRandomEvent()
eventHandler.promptEvent(eventChosen)