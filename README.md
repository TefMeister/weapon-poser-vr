# Weapon Poser: aim, move and resize the weapon in your hand in VR, per weapon

<img src="docs/weapon_poser_icon.png" width="96">

A small desktop window for VR weapon handling. It follows the weapon in the right hand and shows seven sliders for that
weapon: aim it up or down, left or right, roll it, move it forward, up or sideways in the hand, and make it smaller or
bigger (from half its size to one and a half times). Move a slider and the weapon changes in the game at once. It sets
the weapon in hand only; tick **ALL WEAPONS** to set the numbers every weapon starts from.

Called **Gun Poser** until 2026-12-08, when it got the size slider and a name that covers knives and other melee weapons too.

**For now it works with one game: Visceral RE8 (Resident Evil Village VR).** The idea is to make it work across many
games as we mod them.

Made 2026-10-28 for tuning the weapon inside the headset: Window View hangs this window in VR, the same way as its sister
apps [Grip Zones](https://github.com/TefMeister/grip-zones-vr) and [Hand Poser](https://github.com/TefMeister/hand-poser-vr).
It writes the same numbers as Grip Zones' "the gun in the right hand" entry, so the two windows always agree.
The size changes only the weapon itself, never the hands; a weapon you never sized here keeps the size the game gave it.
The controller, through Window View (the same as Hand Poser since 2026-11-24): **LT** on a part ticks its section box (the left stick then walks the sliders of every ticked section), **left stick** picks a slider (a yellow frame), **right stick** tunes it, or every ticked slider in the ticked sections (left / right −1 / +1, up / down −5 / +5, held repeats), **A** ticks the picked slider, **B** unticks the section's sliders, **X** undo / **Y** redo on the last slider used only (the window's one ↶ ↷ pair does the same), and while a grip holds a window nothing here moves. Only the helper window you clicked last answers the buttons (Hand Poser, Grip Zones, Weapon Poser, Animation & Timing):
a click anywhere in it is enough, so ticked boxes in the other windows stay still. Until one is clicked, all answer.

**Still being worked on:** built and tried on a test folder (the size slider 2026-12-08), not yet tried in the headset or
in the game. It will be tweaked as we go.

## Get it

Download the zip from [Releases](https://github.com/TefMeister/weapon-poser-vr/releases), unzip it, right-click
`install.ps1` and choose **Run with PowerShell**. A **Weapon Poser** icon appears on the desktop (an old Gun Poser icon is
taken off); no administrator rights are needed. The game half (the script that moves and sizes the weapon) is part of
Visceral RE8 itself; without it the window opens but has nothing to move.

Or build it yourself: `build.bat` (only the C# compiler that ships with Windows), then `install.ps1`.

## "Unknown Publisher"

Weapon Poser is not signed with a paid certificate, so Windows may call it "Unknown Publisher", and PowerShell may ask before it runs `install.ps1` from a downloaded zip. That is expected for a small free tool and it is safe to go on: choose **Run** (or right-click the zip, **Properties**, tick **Unblock**, then unzip again).

## Taking it off

Close it, then delete the folder `%LOCALAPPDATA%\Programs\WeaponPoser` and the **Weapon Poser** icon on the desktop. Its settings are in `%APPDATA%\GripZonesVR`, which Grip Zones shares: delete that folder only when neither is used any more. The weapon poses you saved sit in each game's own folder (under `reframework\data`) and belong to that game's mod: leave them, unless you are taking the mod off too.

## Credits

Part of the helper apps made with Visceral RE8; the window parts come from Grip Zones (see `shared/`).
If someone should be credited here and is not, please open an issue and we will fix it as soon as possible.

## Licence

MIT for everything in this repository that we wrote.
