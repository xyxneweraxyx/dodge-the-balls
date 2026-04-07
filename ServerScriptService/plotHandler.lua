local rs = game:GetService("ReplicatedStorage")
local sss = game:GetService("ServerScriptService")
local players = game:GetService("Players")

local remotes: Folder = rs.remotes
local plots: Folder = workspace.plots
local bindables = sss.bindables

local plotHandler = {
	
	plots = {
		
		["1"] = {
			owner = "None",
			players = {},
			roundGoing = false
		},

		["2"] = {
			owner = "None",
			players = {},
			roundGoing = false
		},

		["3"] = {
			owner = "None",
			players = {},
			roundGoing = false
		},

		["4"] = {
			owner = "None",
			players = {},
			roundGoing = false
		},

		["5"] = {
			owner = "None",
			players = {},
			roundGoing = false
		},

		["6"] = {
			owner = "None",
			players = {},
			roundGoing = false
		},

		["7"] = {
			owner = "",
			players = {},
			roundGoing = false
		},

		["8"] = {
			owner = "None",
			players = {},
			roundGoing = false
		},

		["9"] = {
			owner = "None",
			players = {},
			roundGoing = false
		}
		
	}
	
}

remotes.startRound.OnServerEvent:Connect(function(player: Player)

	local isRoundPlaying = plotHandler.isRoundPlaying(player)
	local correspondingCurrentPlot = plotHandler.findCorrespondingCurrentPlot(player)

	if not isRoundPlaying and plotHandler.plots[correspondingCurrentPlot]["owner"] == player.Name then

		bindables.startRound:Fire(correspondingCurrentPlot)
		plotHandler.regenerateWalls(correspondingCurrentPlot)

	end

end)

function plotHandler.fetchNilPlots() : {string}
	
	local emptyPlots: {} = {}
	
	for i,v in plotHandler.plots do
		
		if v["owner"] == "None" then
			
			table.insert(emptyPlots, i)
			
		end
		
	end
	
	return emptyPlots
	
end

function plotHandler.plotAssigner(player: Player) : string
	
	local emptyPlotList: {string} = plotHandler.fetchNilPlots()
	local randomPlot: string = tostring(math.random(1,1))
	--table.maxn(emptyPlotList)
	
	plotHandler.plots[randomPlot]["owner"] = player.Name
	table.insert(plotHandler.plots[randomPlot]["players"], player.Name)
	
	local plotPosition = plots[randomPlot].Position
	
	player.CharacterAdded:Wait()
	
	task.wait(0.1)
	
	player.Character.HumanoidRootPart.Position = Vector3.new(plotPosition.X, plotPosition.Y+10, plotPosition.Z)
	
end

function plotHandler.removePlayer(player: Player)
	
	local correspondingPlot = plotHandler.findCorrespondingPlot(player)
	plotHandler.plots[correspondingPlot]["owner"] = "None"
	
end

function plotHandler.findCorrespondingPlot(player: Player)
	
	for i,v in plotHandler.plots do

		if v["owner"] == player.Name then

			return tostring(i)

		end

	end
	
end

function plotHandler.findCorrespondingCurrentPlot(player: Player)

	for i,v in plotHandler.plots do

		if table.find(v["players"],player.Name) then

			return tostring(i)

		end

	end

end

function plotHandler.isRoundPlaying(player: Player)
	
	local findCorrespondingPlot = plotHandler.findCorrespondingPlot(player)
	
	if plotHandler.plots[findCorrespondingPlot]["roundGoing"] == true then
		return true
	else
		plotHandler.plots[findCorrespondingPlot]["roundGoing"] = true -- sets the round to true to prevent issues
		return false
	end
	
end

function plotHandler.addPlayerToPlot(player: Player, plot: string)
	
	local correspondingCurrentPlot = plotHandler.findCorrespondingCurrentPlot(player)
	
	local tableFromPlot = plotHandler.plots[correspondingCurrentPlot]["players"]
	
	table.remove(tableFromPlot, table.find(tableFromPlot, player.Name))
	table.insert(plotHandler.plots[plot]["players"], player.Name)
	
	if plotHandler.plots[plot]["owner"] == player.Name then
		remotes.showStart:FireClient(player)
	else
		remotes.hideStart:FireClient(player)
	end
	
	player.Character.HumanoidRootPart.Position = workspace.plots[plot].Position + Vector3.new(0,10,0)
	
end

function plotHandler.regenerateWalls(plot: string)
	
	for i,v in workspace.plots[plot]:GetChildren() do
		v:Destroy()
	end
	
	for i = 1,4 do
		
		local wall = Instance.new("Part")
		wall.Parent = workspace.plots[plot]
		
		local plotPosition = wall.Parent.Position
		local plotRadius = wall.parent.Size.X/2
		
		wall.CanCollide = false
		wall.Anchored = true
		
		if i == 1 then
			wall.Size = Vector3.new(0.1,50,plotRadius*2)
			wall.Position = plotPosition + Vector3.new(plotRadius,wall.Size.Y/2,0)
		elseif i == 2 then
			wall.Size = Vector3.new(0.1,50,plotRadius*2)
			wall.Position = plotPosition + Vector3.new(-plotRadius,wall.Size.Y/2,0)
		elseif i == 3 then
			wall.Size = Vector3.new(plotRadius*2,50,0.1)
			wall.Position = plotPosition + Vector3.new(0,wall.Size.Y/2,plotRadius)
		elseif i == 4 then
			wall.Size = Vector3.new(plotRadius*2,50,0.1)
			wall.Position = plotPosition + Vector3.new(0,wall.Size.Y/2,-plotRadius)
		end
		
		wall.CanCollide = true
		wall.CastShadow = false
		wall.Transparency = 1
		wall.Color = Color3.new(255,255,255)
		
	end
	
end

function plotHandler.updatePlot(level: number, plot: string)
	
	local plotSize = 50+level*25
	workspace.plots[plot].Size = Vector3.new(plotSize,0.25,plotSize)
	
end

return plotHandler