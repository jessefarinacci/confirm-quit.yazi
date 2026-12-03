--- @since 26.1.22
--- @sync entry

local function entry()
	if #cx.tabs < 2 then
		return ya.emit("quit", {})
	end

	ya.async(function()
		local yes = ya.confirm({
			pos = { "center", w = 62, h = 10 },
			title = "Quit?",
			body = ui.Text("There are multiple tabs open. Are you sure you want to quit?"):wrap(ui.Wrap.YES),
		})
		if yes then
			ya.emit("quit", {})
		end
	end)
end

local function setup() end

return { entry = entry, setup = setup }
