-- This code is meant to replace the default lib.notify function in ox_lib/imports/notify/client.lua
-- Or you can run this in a client script that starts after ox_lib to override it.

local originalNotify = lib.notify

function lib.notify(data)
    -- If no style is provided, initialize an empty table
    if not data.style then
        data.style = {}
    end

    -- Force the position to top or top-left (ox_lib supports 'top', 'top-right', 'top-left', 'bottom', 'bottom-right', 'bottom-left')
    data.position = data.position or 'top-left'

    -- Apply GTA-style CSS
    -- We use a dark, slightly transparent background, sharp edges (no border radius),
    -- and white/grey text colors.
    local gtaStyle = {
        backgroundColor = 'rgba(0, 0, 0, 0.8)',
        borderRadius = '0px',
        color = '#ffffff',
        border = 'none',
        boxShadow = 'none',
        margin = '0',
        padding = '10px',
        fontFamily = 'Chalet London, Arial, sans-serif' -- Assuming a standard GTA font look or fallback
    }

    -- Merge the GTA style with any custom styles passed in the script
    for k, v in pairs(gtaStyle) do
        -- Only override if the script didn't explicitly set this specific style property
        if data.style[k] == nil then
            data.style[k] = v
        end
    end

    -- Style the description text if it exists
    if not data.style['.description'] then
        data.style['.description'] = {
            color = '#c0c0c0', -- slightly dimmer white/grey for description
            fontSize = '14px'
        }
    end

    -- Call the original notify function with the updated data
    -- (If you are pasting this directly into ox_lib, you would just send the NUI message here instead)
    if originalNotify then
        originalNotify(data)
    else
        -- Fallback if we are replacing the function entirely within ox_lib's source
        SendNUIMessage({
            action = 'notify',
            data = data
        })
    end
end
