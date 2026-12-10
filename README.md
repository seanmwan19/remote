# REAPER Remote Control

A remote control for the REAPER DAW, built in Processing. It sends and
receives OSC messages so REAPER can be controlled from my own interface.

## Features
- Transport controls: play, stop, pause, record
- Volume faders for 8 tracks
- Pan buttons for 8 tracks (fully left, fully right, or centre)
- Solo buttons whose brightness follows each track's level
- Two-way sync: changes made in REAPER update the remote

## Requirements
- REAPER
- Processing
- The oscP5 library (Sketch > Import Library > Manage Libraries)

## REAPER setup
1. Options > Preferences > Control/OSC/web > Add > OSC
2. Local listen port: 8000
3. Device IP: 127.0.0.1, device port: 9000
4. Open a project with at least 8 tracks

## How to run
1. Open `ReaperRemote.pde` in Processing
2. Press play in REAPER, then run the sketch

## Code structure
| File | Purpose |
| ReaperRemote.pde | Main sketch: setup, drawing, mouse events, OSC messages |
| Channel.pde | One mixer strip (pan, fader, solo) |
| Fader.pde | Draggable volume fader |
| TransportBtn.pde | Play, stop, pause and record buttons |
| wigBtn.pde | Solo button with level-based brightness |

## Known issues / future work
- Fixed at 8 tracks
- Pan is left, right or centre only
- Possible additions: master fader, mute buttons, more tracks

