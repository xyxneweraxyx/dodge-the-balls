# Dodge the balls — Roblox Game
 
A single-player-per-plot survival game where each player owns their own arena and tries to dodge bouncing balls for as long as possible. Upgrades increase ball difficulty and reward, and a rebirth system resets the plot for exponentially higher earnings.
 
## Gameplay
 
Each player is assigned a plot. From their plot, they can upgrade ball properties (speed, size, color, amount) and player properties (lives, walk speed) before pressing Start. Once started, balls spawn from the edges and bounce around the arena. Getting hit costs a life; losing all lives ends the round. Coins are earned per second survived, scaled by all active upgrades and the rebirth multiplier. Visitors can join another player's plot and earn half the host's coin rate.
 
Between rounds, a random event (survival or dodgeball variant) may be triggered for all players.
 
## Architecture
 
```
ServerScriptService/
  playerHandler.server  — Leaderstats, plot assignment, spawn positioning on join
  plotHandler           — Module: 9-plot ownership map, join/leave logic, round gating, wall regeneration
  roundHandler          — Module: round start/end, ball spawning, per-second timer, coin formula, color progression
  upgradeHandler        — Module: upgrade price tables, per-plot level caps (per rebirth), upgrade application
  eventHandler          — Module: random event picker (survival / dodgeball), prompt logic
  serverTasksHandler    — Fires the event system 5 seconds after start
 
ServerStorage/
  ball/ballScript       — Per-ball movement (TweenService edge-to-edge), collision lives handling, accelerating speed formula, pause on round end
 
StarterGui/
  gameGui/guiHandler    — Upgrade UI, start button, round start/end panels, live counter, coin display
  loadingGui            — Animated "Loading..." dots
 
ReplicatedStorage/
  remotes/              — startRound, roundEnded, updateData, updateLives, updatePrices, askForUpgrade
 
StarterGui/ScreenGui/LocalScript — Pet probability visualizer (Gaussian luck curve, draggable slider, luck boost buttons)
```
 
## Author
 
Roblox project, 2025