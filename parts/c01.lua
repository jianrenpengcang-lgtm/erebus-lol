--[[
    Erebus.lol v2.0 - UI ONLY BUILD (Home + Visual + Settings)
        (UI-only rebrand of the lyra.lol v1.0 line)
    ------------------------------------------------------
    v2.2 (GitHub loadstring + background image on top):
    - The window background image is now drawn ABOVE every toggle and tab
      (topmost layer inside the window, below the popup layers). The image
      stays semi-transparent (Background Strength slider) so the UI still
      shows through, and every control beneath it stays clickable
    - Fullscreen background removed: the background image is the UI's own
      (window) background ONLY - the Theme tab's fullscreen toggle is gone
    - Distribution moved to GitHub raw + loadstring (one line). Older
      pastefy builds stay valid but do NOT include the v2.2 changes
    - UI framework: Obsidian (white558) - same as the original script
    - Replicates ONLY the "Settings" tab of the original Resistance v1.9 UI,
      organized into sidebar sub-tabs: UI / Theme / Config
        * UI     : Menu (player card / keybinds / watermark + presets / minimize),
                   Display (corner radius / DPI / accent color + presets / language /
                   copy theme HEX / font / top-most / snapping / pop-out),
                   Preview (3D character viewport), Notifications
                   (sound id / side / test button / custom preview / volume / checkboxes)
        * Theme  : Background (custom bg dependency box / gradient / fullscreen / video),
                   Visual Effects (glow / shadow / transparent GUI / animations)
        * Config : SaveManager config section + ThemeManager theme options
    - Watermark draggable label included (UI element, updated locally only)
    - Dynamic footer: FPS / Ping / Time (Ping and Time are click-to-copy)
    - Minimized card shows live FPS / Ping while minimized
    - Minimize to card (M key, top-bar button or the Menu checkbox)
    - UI language switch (English / Japanese) for all script-owned element texts
    - Game-related callbacks are replaced with Obsidian Notify placeholders.
    - No business logic (no VC, no anti-kick, no target actions, nothing).

    v5 additions:
    - Notification Persist (stays until closed) + progress-bar Steps on the preview
    - Notification history panel (open / clear / history limit / rebindable key)
    - Draggable watermark position is saved to disk and restored on re-execute
      (auto-save on drag release + Save / Reset buttons)

    v6 additions:
    - Background Image presets: 20 built-in wallpapers in ONE dropdown (+ "None" and
      "Custom URL"). The old duplicate (custom toggle + URL box) is merged into it:
      the URL input now only appears when "Custom URL" is selected.
    - In-UI thumbnail preview of the selected background image (tried inside the box)

    v7 additions:
    - Background Strength slider: how strong the background image shows inside the
      window (the library draws the image with a fixed 0.8 transparency, so the
      script manages the overlay transparency itself and keeps it on every new
      overlay the library creates)
    - Background image search: type a keyword, press Search and it queries the
      Roblox image ID search service (nishikawa.space-z.ai API) and fills the
      results dropdown. Selecting a result previews it in the thumbnail box and
      "Set as Background" applies it to the window. Every result is converted to
      its real image asset id in-client (MarketplaceService) - a raw Decal ID
      does not render - with the CDN URL (720x720) as fallback.
    - Re-execution cleanup: leftover ScreenGuis from a previous run are
      destroyed at startup so the window always comes up.

    v10 additions (Round 10):
    - Background Brightness slider: tints every background overlay darker
      (-50%) or brighter (+50%) with an in-overlay tint frame
    - Background Switch Effect dropdown: Fade / Zoom / Slide / Instant
      transition animation when the background image changes
    - Tab-based Background: assigns a background to the UI / Theme / Config
      sub-tabs and applies it automatically on tab switch (the empty View
      tab always clears the background so the wallpaper can be enjoyed)
    - BGM Player: loops any Sound ID with a volume slider (play/stop toggle)
    - Usage Stats: launch count + accumulated play time persisted to disk,
      shown live on the Config sub-tab with a reset button
    - UI Particles: sakura / snow / star particles drifting over the window
      (input passes through, mobile friendly particle count)
    - UI Open Animation is now OFF by default: the window starts at its normal
      position (no slide-in). It can be re-enabled via "UI Open Animation"
      in the Visual Effects groupbox.
    - Window POSITION memory is disabled: the window always opens at the
      default position. Size + sidebar width are still saved and restored.

    v11 additions (Round 11):
    - Copy Current BG URL button (setclipboard) + Save BG as PNG button
      (asset ids are resolved to a CDN url, then downloaded via HttpGet and
      written to lyra.lol/bg_saves/)
    - BGM Playlist: add / remove tracks (from the BGM ID box), skip button,
      shuffle toggle, persisted to bgm_playlist.json
    - BGM fade in/out (1.5s) on play / stop
    - Background Tint: on/off toggle with color picker + strength slider
      tints the background image with a custom color (0-50%)
    - Window Title rename: changes the top-left title, saved and restored
      (Window:ChangeTitle + label resize)
    - Footer Display toggles: FPS / Ping / Clock / Session time on-off,
      footer segments are rebuilt live
    - Time-based BGM: morning / day / night sound ids with auto switch

    v12 additions (Round 12):
    - Local Track Player: plays the audio files (mp3 / ogg / wav / flac) that
      sit in the executor workspace folder (the folder writefile writes into)
      - files are listed with listfiles and played through getcustomasset,
        so no upload or rbxassetid is needed
      - "Rescan Workspace" refreshes the list, selecting a track plays it
      - play/stop toggle with the same fade and volume slider as the BGM
      - the SoundId BGM player and the local player do not run together

    v13 additions (Round 13):
    - Local track player controls: Previous / Next track buttons with a
      shuffle toggle, Pause / Resume toggle (keeps the playback position),
      and a Seek Position slider (0-100% of the track)
    - Now playing label (current file name) + live time display
      (elapsed / track length, updates twice a second)
    - Quick Control Bar pinned to the window top bar: skip back / pause /
      skip forward buttons + the current track name, usable from every tab
      (toggleable via "Quick Control Bar")

    v14 additions (Round 14):
    - The quick control bar is replaced by a floating NOW PLAYING WIDGET in
      the same style as the watermark: a draggable label showing the current
      track name + elapsed / total time, position saved to disk and restored
      ("Show Now Playing Widget" toggle)
    - Mobile Control Pad: a draggable floating touch button pad (UI toggle /
      previous / pause / next) so playback and the window can be controlled
      without a keyboard ("Show Mobile Control Pad" toggle, position saved)
    - Now Playing button next to the notification bell in the top bar: tap it
      to see the current track name + playback time as a notification

    v15 additions:
    - While the window is minimized (M key / "Minimize Window"), the minimized
      card shows the current track name / playback time / NEXT track instead
      of the FPS / Ping line

    v17 additions:
    - Playback speed slider (50-200%) for the local track player, applied to
      the currently playing sound as well
    - Favorites: toggle the current track, "Play Favorites Only" mode makes
      prev / next / shuffle cycle through favorites only (saved to disk,
      favorites show with a star in the widget + minimized card)
    - Watermark template placeholders: {TRACK} {TRACKTIME} {NEXT}
    - Playback history dropdown (recent 20 tracks, saved to disk)

    v18 additions:
    - The mobile control pad and the "now playing" watermark are fused into
      ONE draggable widget: track name + elapsed / total time on top (with a
      star for favorites), the [UI] / prev / pause / next buttons below
    - "Show Now Playing Widget" now shows / hides the track info part of the
      fused pad (the pad shrinks to buttons-only when it is off)

    v19 additions:
    - The control pad is fused into the WATERMARK itself: the watermark shows
      the track info ({TRACK} / {TRACKTIME} template placeholders) and the
      [UI] / prev / pause / next button row rides right below the watermark
      label, following it when it is dragged (visibility follows too)
    - The default "Detailed" watermark preset now includes the track name and
      playback time lines
    - Local track volume is capped at 1.0: raw music files are already full
      scale, so the old BGM gain (up to 10) only clipped and distorted them

    v20 additions:
    - The control button row now lives INSIDE the Obsidian watermark label
      (below its text, centered): it uses the label's own background / outline
      / drag / scale and hides together with the watermark automatically
    - The separate follow-position logic from v19 is no longer needed

    v21 additions:
    - The watermark is now a MUSIC-ONLY horizontal bar: "♪ track  time"
      (favorites show a star) - the FPS / ping / clock template system and
      its Menu controls (format input / presets / reset) are gone
    - A "-" mark at the right end of the bar collapses / expands the control
      button row below it (opens downward, Obsidian-style toggle)

    v26 additions:
    - FIX: the top-left pinch-open reveal now ACTUALLY plays. The animation
      wrote to UIScale.ScaleSize, which is not a real property (the engine
      property is UIScale.Scale), so the pcall swallowed the error and the
      window just popped in with no animation. The property is fixed
      everywhere (open reveal / hover / click / cursor / background zoom
      effects) and the reveal got a restore failsafe so the layout can never
      stay pinched
    - The [UI] button is removed from the expanded music panel - the pad is
      now purely transport controls (prev / pause / next / shuffle / favorite)
    - Cleaner expanded panel layout: larger touch-friendly buttons with more
      spacing, an Obsidian divider line between the buttons and the track
      list, rounded list entries
    - The boot loader types "lyra.lol" in the pixel ARCADE font and the
      card is fully Obsidian-styled: it uses the real AddDraggableMenu and
      falls back to a hand-built theme card if the menu can not be created,
      so the loader can never silently disappear

    v27 additions:
