---------------------
---- MY PROGRAMS ----
---------------------

local clipDb = (os.getenv("XDG_RUNTIME_DIR") or "/run/user/1000") .. "/cliphist.db"

local function run_or_raise(class, cmd)
	return function()
		for _, w in ipairs(hl.get_windows()) do
			if w.class == class then
				local escaped = class:gsub("([%.%+%-%*%?%[%]%^%$%(%)%%])", "\\%1")
				hl.dispatch(hl.dsp.focus({ window = "class:^(" .. escaped .. ")$" }))
				return
			end
		end
		hl.exec_cmd("uwsm-app -- " .. cmd)
	end
end

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + Q", run_or_raise("com.mitchellh.ghostty", "ghostty"))
hl.bind(mainMod .. " + B", run_or_raise("vivaldi-stable", "xdg-open https://"))
hl.bind(mainMod .. " + W", hl.dsp.window.close())
hl.bind(
	mainMod .. " + BACKSPACE",
	hl.dsp.exec_cmd(
		"command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown -t 'Logging out...' || hyprctl dispatch 'hl.dsp.exit()'"
	)
)
hl.bind(mainMod .. " + E", run_or_raise("org.gnome.Nautilus", "nautilus"))
hl.bind(mainMod .. " + N", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd("rofi -show drun -run-command 'uwsm-app -- {cmd}'"))
hl.bind(
	mainMod .. " + V",
	hl.dsp.exec_cmd(
		string.format(
			[[sh -c 'cliphist -db-path "%s" list 2>/dev/null | rofi -dmenu -i -p "Clipboard" | cliphist -db-path "%s" decode | wl-copy']],
			clipDb,
			clipDb
		)
	)
)
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.layout("togglesplit")) -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd(
		[[sh -c "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle; wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q MUTED && notify-send -u low 'Audio Muted' || notify-send 'Audio Unmuted'"]]
	),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd(
		[[sh -c "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle; wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && notify-send -u low 'Mic Muted' || notify-send 'Mic Unmuted'"]]
	),
	{ locked = true, repeating = true }
)
hl.bind(
	"F13",
	hl.dsp.exec_cmd(
		[[sh -c "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle; wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q MUTED && notify-send -u low 'Mic Muted' || notify-send 'Mic Unmuted'"]]
	),
	{ locked = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Reload Hyprland
hl.bind(mainMod .. " + ALT + H", hl.dsp.exec_cmd("hyprctl reload"))

-- Display management
hl.bind(
	mainMod .. " + P",
	hl.dsp.exec_cmd(
		[=[sh -c 'choice=$(printf "Extend (Right)\nExtend (Left)\nMirror\nPrimary Only\nExternal Only\nDefault / Reset\n" | rofi -dmenu -i -p "Display"); [ -n "$choice" ] && hyprctl eval "require(\"hypr.monitors\").apply([[$choice]])"']=]
	)
)

-- Screen locking and Bar toggles
hl.bind(mainMod .. " + CTRL + L", hl.dsp.exec_cmd("uwsm-app -- hyprlock"))
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd("pkill -SIGUSR1 waybar"))
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd("pkill -SIGUSR2 waybar"))

-- Fullscreen toggles
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + G", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Push the current workspace to the next monitor, then follow it
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.workspace.move({ monitor = "+1" }))

-- Screenshots
hl.bind("PRINT", hl.dsp.exec_cmd("hyprscreenshot --notify"))
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd("hyprscreenshot --all --notify"))

-- Window cycle on Super-Tab
hl.bind("SUPER + Tab", function()
	hl.dispatch(hl.dsp.window.cycle_next())
	hl.dispatch(hl.dsp.window.bring_to_top())
end)

-- Notifications (Mako)
hl.bind(mainMod .. " + CTRL + N", hl.dsp.exec_cmd("makoctl dismiss"))
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd("makoctl dismiss -a"))
hl.bind(mainMod .. " + ALT + N", hl.dsp.exec_cmd("makoctl mode -t dnd"))
