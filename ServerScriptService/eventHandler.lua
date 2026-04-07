-- SERVICES
local players = game:GetService("Players")
local rs = game:GetService("ReplicatedStorage")

-- GAME USAGE
local remotes = rs.remotes

local eventHandler = {}

function eventHandler.pickRandomEvent()
	
	local randomEvent = math.random(1,2)
	
	if randomEvent == 1 then
		return "survival"
	end
	
	if randomEvent == 2 then
		return "dodgeball"
	end
	
end

function eventHandler.promptEvent(event: string)
	
	for _,player in players:GetPlayers() do
		
		local willJoin = remotes.isPlayerJoiningEvent:InvokeClient(player, event)
		
		if willJoin then
			player.Character.HumanoidRootPart.Position = Vector3.new(2000,5,0)
		end
		
	end
	
end

function eventHandler.startEvent(players)
	
end

function eventHandler.playEvent(event)
	
end

return eventHandler