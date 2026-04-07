local loadingGui = script.Parent
local numberOfDots = 0

while loadingGui.Enabled do
	
	task.wait(0.3)
	
	numberOfDots += 1
	if numberOfDots == 4 then numberOfDots = 0; end
	
	if numberOfDots == 0 then
		loadingGui.Frame.TextLabel.Text = "Loading"
	elseif numberOfDots == 1 then
		loadingGui.Frame.TextLabel.Text = "Loading."
	elseif numberOfDots == 2 then
		loadingGui.Frame.TextLabel.Text = "Loading.."
	elseif numberOfDots == 3 then
		loadingGui.Frame.TextLabel.Text = "Loading..."
	end
	
end