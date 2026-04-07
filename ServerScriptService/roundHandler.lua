local rs = game:GetService("ReplicatedStorage")
local ss = game:GetService("ServerStorage")
local sss = game:GetService("ServerScriptService")
local players = game:GetService("Players")
local plotHandler = require(sss.plotHandler)

local remotes: Folder = rs.remotes
local bindables = sss.bindables

local ball = ss.ball

local roundHandler = {
	
	rounds = {
		
		["1"] = {
			
			playersAlive = {
				
			},
			
			ballData = {
				ballSpeed = 0,
				ballSize = 0,
				ballColor = 0,
				ballAmount = 0,
			},
			
			roundData = {
				roundTime = 0,
				cashMultiplier = 1,
				areaSize = 0
			},
			
			playerData = {
				walkSpeed = 0,
				amountofLives = 0
			},
			
			gamepassData = {
				multicolorBall = false,
				auraPass = false,
				doubleLives = false,
				pauseGame = false
			},
			
			priceData = {
				ballSpeed = 150,
				ballSize = 200,
				ballColor = 300,
				ballAmount = 500,
				areaSize = 20000,
				amountofLives = 250,
				walkSpeed = 100,
			},
			
		}

	}
	
}

bindables.startRound.Event:Connect(function(plot)

	roundHandler.startRound(plot)

end)

function roundHandler.startRound(plot: string)
	
	for i,v in plotHandler.plots[plot].players do
		roundHandler.rounds[plot].playersAlive[v] = roundHandler.rounds[plot].playerData.amountofLives+1
		players:FindFirstChild(v).Character.HumanoidRootPart.Position = workspace.plots[plot].Position + Vector3.new(0,10,0)
		players:FindFirstChild(v).Character.Humanoid.WalkSpeed = 12 + roundHandler.rounds[plot].playerData.walkSpeed*3
		remotes.startRound:FireClient(players:FindFirstChild(v))
	end
	
	roundHandler.rounds[plot].roundData.roundTime = 0
	
	local parameters = roundHandler.rounds[plot]
	
	local timer = coroutine.create(function()
		
		local condition = true
		local checker
		local i = 0
		
		repeat
			
			task.wait(0.2)
			i += 1
			
			-- updates player data every second
			
			if i == 5 then
				
				i = 0
				
				roundHandler.rounds[plot].roundData.roundTime += 1

				for i,v in roundHandler.rounds[plot].playersAlive do
					
					local correspondingPlot = plotHandler.findCorrespondingPlot(players:FindFirstChild(i))
					local coins = roundHandler.calculateCoins(correspondingPlot)
					
					players:FindFirstChild(i).leaderstats:FindFirstChild("Current Time").Value = roundHandler.rounds[plot].roundData.roundTime
					remotes.updateData:FireClient(players:FindFirstChild(i), roundHandler.rounds[plot].roundData.roundTime, coins)
					
				end
				
			end
			
			-- checks if all players are dead

			checker = true

			for i,v in roundHandler.rounds[plot].playersAlive do

				if v >= 1 then

					checker = false
					break

				end

			end

			if checker == true then

				condition = false

			end
			
		until condition == false
		
		roundHandler.endRound(plot)
		
	end)
	
	roundHandler.spawnBalls(plot, parameters)
	
	task.wait(3)
	
	coroutine.resume(timer)
	
end

function roundHandler.spawnBalls(plot: string, parameters: parameters)
	
	local ballAmount = parameters.ballData.ballAmount+1
	
	for i = 1,ballAmount do
		
		roundHandler.spawnSingularBall(plot, parameters)
		
	end
	
end

function roundHandler.spawnSingularBall(plot: string, parameters: parameters)
	
	local plotWorkspace: BasePart = workspace.plots[plot]
	
	local sizeFormula = 8 + parameters.ballData.ballSize*(0.2+roundHandler.rounds[plot].roundData.areaSize*0.1) + roundHandler.rounds[plot].roundData.areaSize * 0.5
	local speedFormula = 20+parameters.ballData.ballSpeed*(1+roundHandler.rounds[plot].roundData.areaSize*0.15)
	
	local newBall = ball:Clone()
	newBall.Parent = plotWorkspace
	newBall.Size = Vector3.new(sizeFormula,sizeFormula,sizeFormula)
	newBall.ballSpeed.Value = speedFormula
	newBall.BrickColor = BrickColor.new(roundHandler.fetchColor(plot, parameters.ballData.ballColor))
	
	local x,z = roundHandler.decidePosition(plot)
	
	newBall.Position = plotWorkspace.Position + Vector3.new(x,sizeFormula/2,z)
	
end

function roundHandler.decidePosition(plot: string) -- Decides the position the ball will spawn at
	
	local areaSize = 50+(roundHandler.rounds[plot].roundData.areaSize)*25
	local areaRadius = areaSize/2 - 1

	local randomSide = math.random(1,4)
	local x,z

	if randomSide == 1 then
		x = areaRadius+1
		z = math.random(-areaRadius,areaRadius)
	elseif randomSide == 2 then
		x = -areaRadius-1
		z = math.random(-areaRadius,areaRadius)
	elseif randomSide == 3 then
		x = math.random(-areaRadius,areaRadius)
		z = areaRadius+1
	elseif randomSide == 4 then
		x = math.random(-areaRadius,areaRadius)
		z = -areaRadius-1
	end
	
	return x,z
	
end

function roundHandler.endRound(plot: string)
	
	for i,v in workspace.plots[plot]:GetChildren() do
		
		v:Destroy()
		
	end
	
	for i,v in roundHandler.rounds[plot]["playersAlive"] do
		
		local correspondingPlot = plotHandler.findCorrespondingPlot(players:FindFirstChild(i))
		local coins = roundHandler.calculateCoins(correspondingPlot)
		
		-- Divide coin by 2 if you're not the plot owner, for balancing
		if i ~= plotHandler.plots[plot]["owner"] then
			coins = coins/2
		end
		
		-- Update time if there's a PB
		if roundHandler.rounds[plot].roundData.roundTime-1 > players:FindFirstChild(i).leaderstats:FindFirstChild("Best Time").Value then
			players:FindFirstChild(i).leaderstats:FindFirstChild("Best Time").Value = roundHandler.rounds[plot].roundData.roundTime-1
		end
		
		players:FindFirstChild(i).leaderstats.Coins.Value += coins
		remotes.roundEnded:FireClient(players:FindFirstChild(i), players:FindFirstChild(i).leaderstats.Coins.Value)
		table.remove(roundHandler.rounds[plot]["playersAlive"], v)
		players:FindFirstChild(i).leaderstats:FindFirstChild("Current Time").Value = 0
		players:FindFirstChild(i).Character.Humanoid.WalkSpeed = 16
		
	end
	
	plotHandler.plots[plot]["roundGoing"] = false
	
end

function roundHandler.calculateCoins(plot: string)
	
	local playerPlot: parameters = roundHandler.rounds[plot] -- ajouter une différenciation pour le plot du joueur
	
	local upgradesBoost =
		(playerPlot.ballData.ballSpeed * 1 +
		playerPlot.ballData.ballSize * 0.7 +
		playerPlot.ballData.ballColor * 0.3 +
		playerPlot.ballData.ballAmount * 2.5 +
		playerPlot.playerData.amountofLives * 0.4 +
		playerPlot.playerData.walkSpeed * 0.2)

	local rebirthMultiplier = math.pow(3, playerPlot.roundData.areaSize)
	
	local timeSurvived = roundHandler.rounds[plot].roundData.roundTime
	local mainFormula = (4*timeSurvived + (math.pow(timeSurvived, 2) / 50)) * (1 + upgradesBoost) * rebirthMultiplier

	return math.round(mainFormula)
	
end

function roundHandler.fetchColor(plot: string, colorUpgrade: number)
	
	if colorUpgrade == 0 then
		return "Really red"
	end
	
	if colorUpgrade == 1 then
		return "Deep orange"
	end
	
	if colorUpgrade == 2 then
		return "New Yeller"
	end
	
	if colorUpgrade == 3 then
		return "Bright green"
	end
	
	if colorUpgrade == 4 then
		return "Cyan"
	end
	
	if colorUpgrade == 5 then
		return "Really blue"
	end
	
	if colorUpgrade == 6 then
		return "Lime green"
	end
	
	if colorUpgrade == 7 then
		return "Earth green"
	end
	
	if colorUpgrade == 8 then
		return "Magenta"
	end
	
	if colorUpgrade == 9 then
		return "Eggplant"
	end
	
	if colorUpgrade == 10 then
		return "CGA brown"
	end
	
end

return roundHandler