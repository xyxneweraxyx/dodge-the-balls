local players = game:GetService("Players")
local sss = game:GetService("ServerScriptService")
local plotHandler = require(sss.plotHandler)
local roundHandler = require(sss.roundHandler)
local upgradeHandler = require(sss.upgradeHandler)

players.PlayerAdded:Connect(function(player)
	
	local leaderstats = Instance.new("Folder")
	leaderstats.Parent = player
	leaderstats.Name = "leaderstats"
	
	local rebirths = Instance.new("IntValue")
	rebirths.Parent = leaderstats
	rebirths.Name = "Rebirths"
	
	local coins = Instance.new("IntValue")
	coins.Parent = leaderstats
	coins.Name = "Coins"
	
	local bestTimeSurvived = Instance.new("IntValue")
	bestTimeSurvived.Parent = leaderstats
	bestTimeSurvived.Name = "Best Time"
	
	local timeSurvived = Instance.new("IntValue")
	timeSurvived.Parent = leaderstats
	timeSurvived.Name = "Current Time"
	
	plotHandler.plotAssigner(player)
	local correspondingPlot = plotHandler.findCorrespondingPlot(player)
	
	-- load data (getasync and then just copypaste the thing in roundHandlers[round] at the corresponding plot)
	
	local playerPlotLevel = tostring(roundHandler.rounds[correspondingPlot]["roundData"]["areaSize"])
	
	upgradeHandler.updatePrices(player, roundHandler.rounds[correspondingPlot], upgradeHandler.maxLevelData[playerPlotLevel], correspondingPlot, player.leaderstats.Coins.Value)
	
	local plotLevel = roundHandler.rounds[correspondingPlot].roundData.areaSize*25
	workspace.plots[correspondingPlot].Size = Vector3.new(50+plotLevel, 0.5, 50+plotLevel)
	
	task.wait(1)
	
	coins.Value += 50000
	
	player.CharacterAdded:Connect(function()
		
		local camera = workspace:WaitForChild("Camera")
		
		task.wait(0.5)
		
		
		local correspondingCurrentPlot = plotHandler.findCorrespondingCurrentPlot(player)
		player.Character.HumanoidRootPart.Position = workspace.plots[correspondingPlot].Position + Vector3.new(0,10,0)
		
	end)
	
end)

players.PlayerRemoving:Connect(function(player)
	
	plotHandler.removePlayer(player)
	
end)