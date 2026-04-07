local rs = game:GetService("ReplicatedStorage")
local players = game:GetService("Players")
local remotes = rs.remotes

local player = players.LocalPlayer

local gameGui = player.PlayerGui.gameGui
local playerUpgrades = gameGui.playerUpgrades
local ballUpgrades = gameGui.ballUpgrades

local startButton = gameGui.startFrame.startButton
local statButtons = gameGui.buttonsTextStats

startButton.Visible = true

gameGui.amountofLives.Visible = false
gameGui.amountofLives.Active = false

----- Functions

local function startRound() -- Starts round when start button pressed
	
	remotes.startRound:FireServer()
	
end

local function updatePrices(parameters, parameters2, playerCoins)
	
	for i,v in ballUpgrades.upgrades:GetChildren() do

		if v:IsA("Frame") then
			
			if v.Name == "ballAmount" then
				v.multiplierBox.amount.Text = tostring(math.round(10*2.5*parameters.ballData[tostring(v)])/10).."x"
			end
			
			if v.Name == "ballSpeed" then
				v.multiplierBox.amount.Text = tostring(math.round(10*parameters.ballData[tostring(v)])/10).."x"
			end
			
			if v.Name == "ballSize" then
				v.multiplierBox.amount.Text = tostring(math.round(10*0.7*parameters.ballData[tostring(v)])/10).."x"
			end
			
			if v.Name == "ballColor" then
				v.multiplierBox.amount.Text = tostring(math.round(10*0.3*parameters.ballData[tostring(v)])/10).."x"
			end
			
			if v.Name == "areaSize" then
				v.multiplierBox.amount.Text = tostring(math.round(10*math.pow(3,parameters.roundData[tostring(v)]))/10).."x"
			end

			if not (v.Name == "areaSize") then
				v.amountBox.amount.Text = tostring(parameters.ballData[tostring(v)]).."/"..tostring(parameters2[v.Name])
			else
				v.amountBox.amount.Text = tostring(parameters.roundData[tostring(v)]).."/6"
			end

			v.priceBox.price.Text = tostring(parameters.priceData[tostring(v)])

		end

	end

	for i,v in playerUpgrades.upgrades:GetChildren() do
		
		if v.Name == "walkSpeed" then
			v.multiplierBox.amount.Text = tostring(math.round(10*0.2*parameters.playerData[tostring(v)])/10).."x"
		end
		
		if v.Name == "amountofLives" then
			v.multiplierBox.amount.Text = tostring(math.round(10*0.4*parameters.playerData[tostring(v)])/10).."x"
		end

		if v:IsA("Frame") then

			v.amountBox.amount.Text = tostring(parameters.playerData[tostring(v)]).."/"..tostring(parameters2[v.Name])
			v.priceBox.price.Text = tostring(parameters.priceData[tostring(v)])

		end

	end
	
	statButtons.totalCoins.coins.Text = tostring(playerCoins)
	
end

----- Events

for i,v in ballUpgrades.upgrades:GetChildren() do
	
	if v:IsA("Frame") then
		
		if not (v.Name == "areaSize") then
			
			local buyButton: TextButton = v.buyButton

			buyButton.MouseButton1Click:Connect(function()

				remotes.askForUpgrade:FireServer(v.Name, "ballData")

			end)
			
		else
			
			local buyButton: TextButton = v.buyButton

			buyButton.MouseButton1Click:Connect(function()

				remotes.askForUpgrade:FireServer(v.Name, "roundData")

			end)
		
			
		end
		
	end
	
end

for i,v in playerUpgrades.upgrades:GetChildren() do

	if v:IsA("Frame") then

		local buyButton: TextButton = v.buyButton

		buyButton.MouseButton1Click:Connect(function()

			remotes.askForUpgrade:FireServer(v.Name, "playerData")

		end)

	end

end

remotes.showStart.OnClientEvent:Connect(function()
	
	startButton.Visible = true
	startButton.Active = true
	
end)

remotes.hideStart.OnClientEvent:Connect(function()
	
	startButton.Visible = false
	startButton.Active = false
	
end)

remotes.startRound.OnClientEvent:Connect(function()
	
	for i,v: Frame in gameGui:GetChildren() do

		v.Visible = false
		v.Active = false

	end

	gameGui.buttonsTextStats.Visible = true
	gameGui.buttonsTextStats.Active = true
	
	gameGui.amountofLives.Visible = true
	gameGui.amountofLives.Active = true
	
	local livesAmount = string.split(gameGui.playerUpgrades.upgrades.amountofLives.amountBox.amount.Text, "/")
	gameGui.amountofLives.lives.Text = tostring(tonumber(livesAmount[1])+1)
	
	
	
end)

remotes.roundEnded.OnClientEvent:Connect(function(coins)
	
	for i,v: Frame in gameGui:GetChildren() do

		v.Visible = true
		v.Active = true

	end
	
	gameGui.amountofLives.Visible = false
	gameGui.amountofLives.Active = false
	
	statButtons.timeSurvived.timer.Text = "0"
	statButtons.coinsGained.coins.Text = "0"
	statButtons.totalCoins.coins.Text = tostring(coins)
	
end)

startButton.MouseButton1Click:Connect(function()
	
	startRound()
	
end)

remotes.updateData.OnClientEvent:Connect(function(timeSurvived, coinsEarned)
	
	statButtons.timeSurvived.timer.Text = tostring(timeSurvived)
	statButtons.coinsGained.coins.Text = tostring(coinsEarned)
	
end)

remotes.updatePrices.OnClientEvent:Connect(function(parameters, parameters2, playerCoins)
	
	if playerCoins then
		updatePrices(parameters, parameters2, playerCoins)
	else
		updatePrices(parameters, parameters2, 0)
	end
	
end)

remotes.updateLives.OnClientEvent:Connect(function(livesAmount)
	
	gameGui.amountofLives.lives.Text = tostring(livesAmount)
	
end)

remotes.isPlayerJoiningEvent.OnClientInvoke = function()
	
	print("hi!")
	
	task.wait(1)
	
	return true
	
end