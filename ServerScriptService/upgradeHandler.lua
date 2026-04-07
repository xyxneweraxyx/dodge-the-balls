local sss = game:GetService("ServerScriptService")
local rs = game:GetService("ReplicatedStorage")
local roundHandler = require(sss.roundHandler)
local plotHandler = require(sss.plotHandler)
local remotes = rs.remotes

local upgradeHandler = {
	
	maxLevelData = {
		
		["0"] = {
			ballSpeed = 5,
			ballSize = 3,
			ballColor = 2,
			ballAmount = 2,
			amountofLives = 2,
			walkSpeed = 10,
			areaSize = 6
		},
		
		["1"] = {
			ballSpeed = 8,
			ballSize = 5,
			ballColor = 5,
			ballAmount = 3,
			amountofLives = 4,
			walkSpeed = 15,
			areaSize = 6
		},
		
		["2"] = {
			ballSpeed = 13,
			ballSize = 5,
			ballColor = 10,
			ballAmount = 5,
			amountofLives = 7,
			walkSpeed = 25,
			areaSize = 6
		},
		
		["3"] = {
			ballSpeed = 5, -- to do from here
			ballSize = 3,
			ballColor = 4,
			ballAmount = 2,
			amountofLives = 5,
			walkSpeed = 10,
			areaSize = 6
		},
		
		["4"] = {
			ballSpeed = 5,
			ballSize = 3,
			ballColor = 4,
			ballAmount = 2,
			amountofLives = 5,
			walkSpeed = 10,
			areaSize = 6
		},
		
		["5"] = {
			ballSpeed = 5,
			ballSize = 3,
			ballColor = 4,
			ballAmount = 2,
			amountofLives = 5,
			walkSpeed = 10,
			areaSize = 6
		},
		
		["6"] = {
			ballSpeed = 20,
			ballSize = 12,
			ballColor = 10,
			ballAmount = 9,
			amountofLives = 12,
			walkSpeed = 40,
			areaSize = 7
		},
		
	},
	
	priceData = {
		
		["ballAmount"] = {
			[1] = 400,
			[2] = 700,
			[3] = 1500,
			[4] = 2500,
			[5] = 4250,
			[6] = 7000,
			[7] = 12000,
			[8] = 18000,
			[9] = 28000,
			[10] = 500,
			[11] = 500,
			[12] = 500,
			[13] = 500,
			[14] = 500,
			[15] = 500,
			[16] = 500,
			[17] = 500,
			[18] = 500,
			[19] = 500,
			[20] = 500
			
		},
		
		["ballSpeed"] = {
			[1] = 200,
			[2] = 400,
			[3] = 800,
			[4] = 1400,
			[5] = 2200,
			[6] = 3500,
			[7] = 5000,
			[8] = 6700,
			[9] = 8500,
			[10] = 13000,
			[11] = 20000,
			[12] = 27000,
			[13] = 500,
			[14] = 500,
			[15] = 500,
			[16] = 500,
			[17] = 500,
			[18] = 500,
			[19] = 500,
			[20] = 500,
			[21] = 500,
			[22] = 500,
			[23] = 500,
			[24] = 500,
			[25] = 500
		},
		
		["ballSize"] = {
			[1] = 350,
			[2] = 600,
			[3] = 1000,
			[4] = 1800,
			[5] = 2400,
			[6] = 4000,
			[7] = 6500,
			[8] = 9000,
			[9] = 13000,
			[10] = 500,
			[11] = 500,
			[12] = 500,
			[13] = 500,
			[14] = 500,
			[15] = 500,
			[16] = 500,
			[17] = 500,
			[18] = 500,
			[19] = 500,
			[20] = 500
		},
		
		["ballColor"] = {
			[1] = 150,
			[2] = 500,
			[3] = 1500,
			[4] = 3000,
			[5] = 5000,
			[6] = 8000,
			[7] = 12000,
			[8] = 15000,
			[9] = 20000,
			[10] = 500,
			[11] = 500,
			[12] = 500,
			[13] = 500,
			[14] = 500,
			[15] = 500,
			[16] = 500,
			[17] = 500,
			[18] = 500,
			[19] = 500,
			[20] = 500
		},
		
		["walkSpeed"] = {
			[1] = 100,
			[2] = 130,
			[3] = 200,
			[4] = 350,
			[5] = 600,
			[6] = 1000,
			[7] = 1300,
			[8] = 1800,
			[9] = 2500,
			[10] = 3250,
			[11] = 4100,
			[12] = 5500,
			[13] = 8000,
			[14] = 11000,
			[15] = 16000,
			[16] = 25000,
			[17] = 40000,
			[18] = 75000,
			[19] = 110000,
			[20] = 170000,
			[21] = 300000,
			[22] = 500000,
			[23] = 720000,
			[24] = 1000000,
			[25] = 1300000,
			[26] = 500,
			[27] = 500,
			[28] = 500,
			[29] = 500,
			[30] = 500,
			[31] = 500,
			[32] = 500,
			[33] = 500,
			[34] = 500,
			[35] = 500,
			[36] = 500,
			[37] = 500,
			[38] = 500,
			[39] = 500,
			[40] = 500
		},
		
		["amountofLives"] = {
			[1] = 500,
			[2] = 2500,
			[3] = 10000,
			[4] = 35000,
			[5] = 100000,
			[6] = 200000,
			[7] = 400000,
			[8] = 1000000,
			[9] = 3000000,
			[10] = 500,
			[11] = 500,
			[12] = 500,
			[13] = 500,
			[14] = 500,
			[15] = 500,
			[16] = 500,
			[17] = 500,
			[18] = 500,
			[19] = 500,
			[20] = 500
		},
		
		["areaSize"] = {
			[1] = 20000,
			[2] = 750000,
			[3] = 5000000,
			[4] = 35000000,
			[5] = 140000000,
			[6] = 700000000,
		}
		
	}
	
}

remotes.askForUpgrade.OnServerEvent:Connect(function(player, upgrade, sectiontoUpgrade)
	
	local correspondingPlot = plotHandler.findCorrespondingPlot(player)
	upgradeHandler.upgradeFunction(player, upgrade, sectiontoUpgrade, correspondingPlot)
	
end)

function upgradeHandler.updatePrices(player: Player, parameters, parameters2, plot, playerCoins)
	
	for i,v in parameters.ballData do
		local levelOfTheUpgrade = parameters.ballData[i] + 1
		parameters.priceData[i] = upgradeHandler.priceData[i][levelOfTheUpgrade]
	end
	
	for i,v in parameters.playerData do
		local levelOfTheUpgrade = parameters.playerData[i] + 1
		parameters.priceData[i] = upgradeHandler.priceData[i][levelOfTheUpgrade]
	end
	
	local levelOfTheUpgrade = parameters.roundData.areaSize + 1
	parameters.priceData["areaSize"] = upgradeHandler.priceData["areaSize"][levelOfTheUpgrade]
	
	remotes.updatePrices:FireClient(player, parameters, parameters2, playerCoins)
	
end

function upgradeHandler.upgradeFunction(player: Player, upgrade: string, sectiontoUpgrade: string, playerPlot: string)
	
	local playerCoins = player.leaderstats.Coins
	local playerPlotLevel = tostring(roundHandler.rounds[playerPlot]["roundData"]["areaSize"])
	
	local upgradePrices = roundHandler.rounds[playerPlot]["priceData"]
	
	local upgradeSection = roundHandler.rounds[playerPlot][sectiontoUpgrade]
	local maxLevel = upgradeHandler.maxLevelData[playerPlotLevel][upgrade]
	
	if playerCoins.Value >= upgradePrices[upgrade] and upgradeSection[upgrade] < maxLevel then
		
		playerCoins.Value -= upgradePrices[upgrade]
		upgradeSection[upgrade] += 1 
		
		if sectiontoUpgrade == "roundData" then
			
			-- prompt the user to ask if they really wanna buy this (with a remote, and say "if remotefunction then..")
			
			upgradeHandler.plotReset(player, playerPlot)
			playerPlotLevel = tostring(tonumber(playerPlotLevel) + 1)
			plotHandler.updatePlot(playerPlotLevel, playerPlot)
				
		end
		
		upgradeHandler.updatePrices(player, roundHandler.rounds[playerPlot], upgradeHandler.maxLevelData[playerPlotLevel], playerPlot, player.leaderstats.Coins.Value)
		
	end
	
end

function upgradeHandler.plotReset(player: Player, playerPlot: string)
	
	local playerSection = roundHandler.rounds[playerPlot]
	
	for i,v in playerSection.ballData do
		playerSection.ballData[i] = 0
	end
	
	for i,v in playerSection.playerData do
		playerSection.playerData[i] = 0
	end
	
	player.leaderstats.Coins.Value = 0
	
end

return upgradeHandler