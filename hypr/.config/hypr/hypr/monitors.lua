-- jedha
hl.monitor({
	output = "desc:LG Electronics LG ULTRAGEAR 311MATWGVY21",
	mode = "2560x1440@120",
	position = "0x0",
	scale = 1,
})
hl.monitor({
	output = "desc:LG Electronics LG HDR 4K 0x00002991",
	mode = "3840x2160@60.00",
	position = "auto-left",
	scale = 1.5,
})

-- aldhani
hl.monitor({
	output = "desc:Lenovo Group Limited 0x40A9",
	mode = "1920x1080@60",
	position = "0x0",
	scale = 1.0,
})

-- fallback
hl.monitor({
	output = "",
	mode = "preferred",
	position = "auto",
	scale = "auto",
})

local cached_internal
local cached_external

local function discover_displays()
	local monitors = hl.get_monitors()
	local edp, non_edp
	local first

	for _, mon in ipairs(monitors) do
		local name = mon.name
		if name then
			if not first then
				first = name
			end

			if name:match("^eDP") then
				edp = edp or name
			elseif not non_edp then
				non_edp = name
			end
		end
	end

	if edp then
		cached_internal = edp
		cached_external = non_edp or cached_external
	else
		cached_internal = cached_internal or first
		for _, mon in ipairs(monitors) do
			if mon.name and mon.name ~= cached_internal then
				cached_external = mon.name
				break
			end
		end
	end
end

local function apply_mode(mode)
	if mode == "Default / Reset" then
		if cached_external then
			hl.monitor({ output = cached_external, mirror = "", disabled = false })
		end
		if cached_internal then
			hl.monitor({ output = cached_internal, disabled = false })
		end
		hl.exec_cmd("hyprctl reload")
		hl.exec_cmd("notify-send -u normal 'Displays' 'Default layout restored'")
		return
	end

	discover_displays()

	if not cached_internal or not cached_external then
		hl.exec_cmd("notify-send -u low 'Displays' 'No external display detected'")
		return
	end

	if mode == "Extend (Right)" then
		hl.monitor({ output = cached_internal, disabled = false })
		hl.monitor({ output = cached_external, disabled = false, mirror = "", position = "auto-right" })
		hl.exec_cmd(string.format("notify-send -u normal 'Displays' 'Extended to %s (Right)'", cached_external))
	elseif mode == "Extend (Left)" then
		hl.monitor({ output = cached_internal, disabled = false })
		hl.monitor({ output = cached_external, disabled = false, mirror = "", position = "auto-left" })
		hl.exec_cmd(string.format("notify-send -u normal 'Displays' 'Extended to %s (Left)'", cached_external))
	elseif mode == "Mirror" then
		hl.monitor({ output = cached_internal, disabled = false })
		hl.monitor({ output = cached_external, disabled = false, position = "auto", mirror = cached_internal })
		hl.exec_cmd(
			string.format("notify-send -u normal 'Displays' 'Mirrored %s to %s'", cached_internal, cached_external)
		)
	elseif mode == "Primary Only" then
		hl.monitor({ output = cached_internal, disabled = false })
		hl.dispatch(hl.dsp.focus({ monitor = cached_internal }))
		hl.monitor({ output = cached_external, disabled = true, mirror = "" })
		hl.exec_cmd(string.format("notify-send -u low 'Displays' 'Laptop/primary display only (%s)'", cached_internal))
	elseif mode == "External Only" then
		hl.monitor({ output = cached_external, disabled = false, mirror = "", position = "0x0" })
		hl.dispatch(hl.dsp.focus({ monitor = cached_external }))
		hl.monitor({ output = cached_internal, disabled = true })
		hl.exec_cmd(string.format("notify-send -u normal 'Displays' 'External only (%s)'", cached_external))
	end
end

return {
	apply = apply_mode,
}
