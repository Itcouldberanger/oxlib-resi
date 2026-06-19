# GTA Style Notify for ox_lib

This script modifies the default `lib.notify` provided by `ox_lib` to look like standard GTA notifications (square black box with white text, positioned top-left).

## Installation

You have two options to use this code:

### Option 1: Drop-in Replacement Script (Recommended)
You can include `notify_override.lua` in any client script that starts *after* `ox_lib`.
This script intercepts the `lib.notify` calls and automatically applies the GTA-style CSS before passing it back to `ox_lib`.

1. Copy `notify_override.lua` to your resource.
2. Add `client_script 'notify_override.lua'` to your `fxmanifest.lua`.
3. Ensure your resource depends on `ox_lib` so it starts after it.

### Option 2: Hardcode into ox_lib
If you want to enforce this globally without having an extra script running, you can paste the code directly into `ox_lib`.

1. Open `ox_lib/imports/notify/client.lua`.
2. Locate the `lib.notify(data)` function.
3. Replace the entire function with the `lib.notify` function provided in `notify_override.lua`.

## Usage
Once installed, you don't need to change how you call notifications! Any script using standard `lib.notify` will automatically have the styling applied.

```lua
lib.notify({
    title = 'DISPATCH',
    description = 'Call: Robbery in progress\nLocation: Del Perro',
    type = 'inform'
})
```

*Note: For the exact police badge icon to show up, ox_lib's native system relies on FontAwesome icons. The styling in this script will make the box and text look like GTA, but custom image icons are not natively supported by `ox_lib` without modifying its Vue/React UI source code.*
