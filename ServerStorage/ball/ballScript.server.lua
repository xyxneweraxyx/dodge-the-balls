-- MODULES & SERVICES
local sss = game:GetService("ServerScriptService")
local rs = game:GetService("ReplicatedStorage")
local players = game:GetService("Players")
local ts = game:GetService("TweenService")

local bindables = sss.bindables
local remotes = rs.remotes
local roundHandler = require(sss.roundHandler)

-- BALL
local ball: BasePart = script.Parent
local plot: BasePart = ball.Parent

-- PLOT DATA
local plotSize = plot.Size.X
local plotRadius = plot.Size.X/2
local plotCenter = Vector3.new(plot.Position.X,plot.Position.Y,plot.Position.Z)

-- PARAMETERS
local SPEED = ball.ballSpeed.Value
local side, newSide
local paused = false

-- ROUND DATA
local playerTable = roundHandler.rounds[plot.Name].playersAlive

if ball.Position.X == plotCenter.X+plotRadius then
	side = 1
elseif ball.Position.X == plotCenter.X-plotRadius then
	side = 2
elseif ball.Position.Z == plotCenter.Z+plotRadius then
	side = 3
elseif ball.Position.Z == plotCenter.Z-plotRadius then
	side = 4
end

local function magnCalc(currentX, currentZ)
	
	local x,z = currentX, currentZ
	
	repeat
		newSide = math.random(1,4)
	until newSide ~= side
	
	side = newSide
	
	repeat
		
		if side == 1 then
			x = plotCenter.X+plotRadius
			z = plotCenter.Z+math.random(-plotRadius,plotRadius)
		elseif side == 2 then
			x = plotCenter.X-plotRadius
			z = plotCenter.Z+math.random(-plotRadius,plotRadius)
		elseif side == 3 then
			x = plotCenter.X+math.random(-plotRadius,plotRadius)
			z = plotCenter.Z+plotRadius
		elseif side == 4 then
			x = plotCenter.X+math.random(-plotRadius,plotRadius)
			z = plotCenter.Z-plotRadius
		end
		
	until ((plotCenter + Vector3.new(x,0,z)) - Vector3.new(currentX,0,currentZ)).Magnitude > plotSize/2
	
	return x,z
	
end

ball.Touched:Connect(function(hit)
	
	if hit.Parent:FindFirstChild("Humanoid") then
		
		local isPlayerAlreadyDead = false
		
		for i,v in hit.Parent:GetChildren() do -- check if player is already deaad
			
			if v:IsA("MeshPart") then
				
				if v.Transparency ~= 0 then
					
					isPlayerAlreadyDead = true
					break
					
				end
				
			end
			
		end
		
		if not isPlayerAlreadyDead then --if hes alive, then "kill" him
			
			for i,v in hit.Parent:GetChildren() do
				
				if v:IsA("MeshPart") then

					v.Transparency = 0.7

				end
				
			end
			
			playerTable[hit.Parent.Name] -= 1
			remotes.updateLives:FireClient(players:FindFirstChild(hit.Parent.Name), playerTable[hit.Parent.Name])
			
			if playerTable[hit.Parent.Name] == 0 then
				
				local player = players:FindFirstChild(hit.Parent.Name).Character.HumanoidRootPart
				player.Position = Vector3.new(plotCenter.X + plotSize, player.Position.Y, plotCenter.Z)
				
			end
			
			local isEveryoneDead = true
			
			for i,v in playerTable do
				
				if playerTable[i] > 0 then
					
					isEveryoneDead = false
					break
					
				end
				
			end
			
			if isEveryoneDead then
				
				for i,v in playerTable do
					
					for j,k in players:FindFirstChild(i).Character:GetChildren() do

						if k:IsA("MeshPart") then
							
							k.Transparency = 0

						end

					end
					
					remotes.roundEnded:FireClient(players:FindFirstChild(i))
					
				end
				
			end
			
			local revive = coroutine.create(function()
				
				task.wait(2)
				
				for i,v in hit.Parent:GetChildren() do

					if v:IsA("MeshPart") then

						v.Transparency = 0

					end

				end
				
			end)
			
			coroutine.resume(revive)
			
		end
		
	end
	
end)

bindables.playerPaused.Event:Connect(function(deathPlot)
	
	if deathPlot.Name == plot.Name then
		
		paused = true
		ball.Transparency = 0.8
		ball.CanTouch = false
		
		task.wait(2)
		
		ball.CanTouch = true
		ball.Transparency = 0
		paused = false
		
	end
	
end)

ball.Transparency = 0.8
ball.CanTouch = false
task.wait(3)
ball.Transparency = 0
ball.CanTouch = true

local amountOfBalls = table.maxn(plot:GetChildren())-4
local raise = 0
local raise2 = 1
local ballHeight = plotCenter.Y+(ball.Size.Y/2)

local iIncreaser = coroutine.create(function()
	
	while true do
		
		task.wait(1)
		
		local increaser = math.random(4,7)/10 -- the random is to make every ballspeed a bit random
		local divider = amountOfBalls*(100/plotSize)
		print(divider..", "..math.round(100*(0.02+(increaser/divider)))/100)
		
		raise += math.round(100*(0.02+(increaser/divider)))/100
		raise2 += math.round(1000*math.random(5,7)/1500)/1000
		
	end
	
end)

coroutine.resume(iIncreaser)

while true do
	
	task.wait()
	
	if paused == false then
		
		local x,z = magnCalc(ball.Position.X, ball.Position.Z)

		-- calculate time the ball will take (with t = distance/speed)
		local studsPerSecond = (SPEED+raise)*raise2
		local distance = (Vector3.new(ball.Position.X,ballHeight,ball.Position.Z) - Vector3.new(x,ballHeight,z)).Magnitude
		local timeOfAnim = math.round((distance/studsPerSecond)*10)/10

		local tsAnim = TweenInfo.new(timeOfAnim,Enum.EasingStyle.Linear,Enum.EasingDirection.InOut)
		local ballAnim = ts:Create(ball, tsAnim, {Position = Vector3.new(x, ballHeight, z)})

		ballAnim:Play()

		repeat

			task.wait(0.05)

			if paused == true then

				ballAnim:Pause()
				ball.Position = Vector3.new(x, ballHeight, z)

				repeat

					task.wait(0.05)

				until paused == false
				
				break

			end

		until ballAnim.PlaybackState == Enum.PlaybackState.Completed
		
	end
	
end