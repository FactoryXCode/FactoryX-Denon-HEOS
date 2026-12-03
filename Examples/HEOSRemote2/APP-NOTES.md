# Application update notes.
  
    
Requires Windows 10 or later.  
  
NOTES:  
This release is updated for compiler version 23 up to 34.  
SDK version 10.0.28000.2705 (Win 11)  
Minimum supported MfPack version: 4.1.0  
  
Receiver controls, music-file playback and live Windows sound for the Denon AVR-X2700H DAB. No Indy, BASS, FFmpeg or extra audio DLLs.  
  
## Main volume  
  
The main-volume slider replaces the two step buttons. Its displayed number
follows the receiver's absolute 0.0–98.0 scale, using the requested `%` label:
`MV475` displays as **47.5%**, and `MV48` as **48.0%**.  
The value is not converted to relative dB or rescaled to a different percentage.  
  
The slider moves in 0.5 steps. Changes are combined over 150 ms and sent as direct volume commands.  
Only the most recent value is retained while a request is in flight.  
The slider stays usable, and the volume request finishes as soon
as the receiver reports a numeric volume; it does not collect the full 2.5-second status window.  
Receiver-reported limits are reflected in the slider.  
Status refresh synchronizes the slider without sending another volume command.  
  
  
## Main-zone and ZONE2 power  
  
**Main zone on / Main zone standby** control the main zone independently.  
**ZONE2 on / ZONE2 standby** control the second zone independently.  
Standby keeps the receiver connected to mains power; configure Network Control as
Always On to retain remote access while both zones are in standby.  
  
**Read status** refreshes both zones. Status values come from receiver replies;
an unanswered power command is reported as unconfirmed.  
Main-zone standby does not send a ZONE2 standby command, and ZONE2 controls do not cancel the main-zone playlist queue.
  
The controls use Denon's TCP AVR interface on port 23: `ZMON`, `ZMOFF`,
`Z2ON`, `Z2OFF`, and the `ZM?` / `Z2?` status queries. Read-only queries to
the actual receiver returned `ZMOFF` and `Z2OFF` while it was in standby.
    
## Playlist editor, fast file browser and Denon discovery
  
Click **Find Denon** to discover receivers on the local IPv4 interfaces using
SSDP. A device's UPnP description is checked for Denon before accepting it.
A single result fills `MainForm.edHost.Text` automatically. When several
devices reply, choose one from the list at the top; the current receiver is
retained if found. Discovery runs on a background thread. It does not turn on
the receiver or change settings. Manual IP entry remains available.
Live discovery was verified against `192.168.50.103`, which identified itself as `Denon AVR-X2700H`.
  
**Browse** on MainForm and **Open File** in the playlist editor both use
RDJ Pro's `LWFileBrowserExDlg`, including its network browser. Its standard
VCL controls and layout are editable in `LWFileBrowserExDlg.dfm`.
MainForm's browser starts in the folder of the currently selected music file.
Cancel keeps the existing selection.

**Playlist editor** now uses the actual MfRdj Pro editor and its SQLite,
track-library, playlist-manager, scanner, metadata and tag-editor units.
Its layout is copied from `frmPlaylistEditor.dfm` into `HeOsPlaylistForm.dfm`.
Custom `TMPxpButton` controls are replaced with `TButton`.

1. Use **Scan Folder** to populate the database in the background.
2. The library grid stays empty until you enter a search and press **Search**.
   It fetches only matching summary rows using Pro's `SearchTrackSummaries`.
   **Clear**, an empty search and a whitespace search leave it empty.
3. Create/select a named playlist. Add library rows, remove them or move them
   up/down. Changes save automatically to the SQLite database.
4. Right-click a playlist for Pro's load/play actions. Channel 1 routes to the
   Denon receiver. Loading prepares the main-form queue; playing starts it.
5. Use Pro's library context menu or **Tag Editor** for metadata editing.

The database is `Data\RDJLibrary.db` beside the executable. It is created on
first editor use. This update does not copy the RDJ Pro application's database
or import older M3U files. Existing M3U files remain available on disk.
Search, database and playlist-manager behavior are retained from Pro; host
integration is isolated in `DenonRdjBridge.pas`. Local lifecycle adjustments
detach/wait for worker threads when closing forms and clean up queued progress.

Auto-next is enabled by the checkbox on MainForm. It polls HEOS and advances
after observing playback change from play to stop. Use Stop streaming in this
app to cancel the playlist; a stop from another controller can be interpreted
as the end of a track. Tracks too short to be observed playing may require Next.
Auto-next and audible sequential playback still need a live receiver check.
No automatic changes are made to the Denon's stored HEOS queue.

The existing main-form edits and `edHost` component name are preserved.

## Open and build

Before compiling set the necessary fields in  the project settings:  

**Searchpath:**  
..\MfPack\src;
..\FactoryX-HEOS-CLI\AVR\Source  
..\FactoryX-HEOS-CLI\Source  
..\FactoryX-HEOS-CLI\Examples\HEOSRemote2\Controls  
..\FactoryX-HEOS-CLI\Examples\HEOSRemote2\Playlists  
..\FactoryX-HEOS-CLI\Examples\HEOSRemote2\RDJ  
  
Open `HEOSRemote.dproj` in the Delphi IDE.  
Both Win32 and Win64 are supported.
Open `MainForm.pas` and press F12 for the editable VCL form.  
Use Ctrl+F9 to compile and F9 to run. Reopen the project if it was already open during this update.

The compiled executable uses Windows audio and Media Foundation services;
it does not require MfPack to be installed as a runtime package.
  
## Play a music file  
  
1. Confirm the receiver IP at the top (default `192.168.50.103`).
2. Click Browse and choose an MP3, FLAC, WAV, AAC, M4A or WMA file.
3. Leave PC IP blank for automatic network-interface detection.
4. Click Play music file. Allow the app through Windows Firewall on your
   private home network if Windows prompts.
5. Wait for HEOS to buffer and begin playing. Start with MP3 for the first check.
  
The PC serves only the selected file, at a generated URL, on TCP port 8890 by default.  
It does not share a folder or transcode the file.  
Codec support and the file's sample rate/bit depth must match the receiver's capabilities.  
HTTP HEAD and single byte-range requests are supported.  
  
Pause file and Resume file send HEOS playback commands.  
Support for pausing and resuming a particular URL depends on the receiver/format.  
This version does not implement a seek slider; playlist editing is described above.

## Stream Windows sound

1. Keep the PC's normal speakers/headphones as its Windows playback device.
2. Click Stream Windows sound.
3. Play audio in your browser, media player or another Windows application.
4. Click Stop streaming to end capture and request that HEOS stop playback.
  
The app captures the **default multimedia playback device** through WASAPI
loopback, converts to stereo PCM at 44.1 kHz, encodes AAC-LC at 192 kbps using
the Windows Media Foundation encoder, and serves a continuous ADTS AAC URL.
The receiver retrieves this stream through HEOS.  
No microphone is selected.  
Capture starts only when you click the button and ends when stopped or closed.  
No audio is saved to a recording file.  
  
Audio routed by another app to a different output device is outside this capture.  
Stop and restart streaming after changing the default device.  
Protected audio or exclusive-mode playback can be unavailable to loopback.  
Live streaming has receiver/network buffering delay, so it is for listening rather than synchronized games or video.  
Windows sound is stereo, not 7.2.  
The local speakers may still play; this app does not change Windows device volume or route audio away from them.  
Loopback silence can result if you mute the source/output in Windows.  
Adjust listening volume on the Denon instead.  
  
The file and live modes replace one another; they are not mixed together.  
Live mode has Stop rather than Pause, so a resumed connection cannot play a growing backlog of old Windows audio.  
Queued encoded data is bounded.  
  
## Network and diagnostics  
  
- AVR control: outbound TCP 23; HEOS control: outbound TCP 1255.
- Receiver fetches audio: inbound TCP 8890 on the selected PC interface.
- Change HTTP port if 8890 is already in use; change PC IP to a local LAN
  address if automatic detection chooses the wrong interface (for example VPN).
- Set Denon Network Control to Always On for standby access.
- PC and receiver must be able to communicate on the same LAN. Guest Wi-Fi
  isolation or firewall rules may block audio even when AVR commands work.
- HEOS accepting a URL is not proof that the receiver fetched or decoded it.
  The form shows HTTP request count and a log with the URL and HEOS errors.
  Zero requests generally points to a routing/firewall or HEOS playback issue;
  requests with no sound may indicate buffering, file/codec support or silence.
- The HTTP server serves one receiver connection at a time. The generated URL
  is local and temporary; stop streaming when finished.
- No firewall settings or router settings are modified by the app.
- Closing shuts down local capture and serving; Stop streaming also sends
  the receiver's explicit HEOS stop command.
  
## Implementation and reused source  
  
- `Heos.Sockets.pas`: native Windows sockets and bounded receiver connections.  
- `AVR.Transport.pas`: existing AVR commands.
- `Heos.Playback.pas`: HEOS player discovery, URL playback and playback state.
- `Heos.AudioServer.pas`: selected-file HTTP and bounded live AAC delivery.
- `Heos.Loopback.pas`: dedicated capture thread using the WASAPI pattern from
  MfPack's `Samples\MfCaptureVideoFromGPU II\WasapiLoopbackCapture.pas`.
- `Heos.AacEncoder.pas`: adapted from
  `Samples\MFRDJ Samples\MfRdjJ\MfBroadcastEncoderAac.pas`. Removes RDJ UI/setup
  dependencies and enables ADTS framing for HTTP audio playback.
  
  
References:  
  
- Denon model manual: https://manuals.denon.com/AVRX2700H/EU/EN/
- HEOS CLI (Play URL): https://assets.denon.com/documentmaster/us/heos_cli_protocolspecification-version.pdf
- Windows loopback: https://learn.microsoft.com/en-us/windows/win32/coreaudio/loopback-recording
- Windows AAC encoder: https://learn.microsoft.com/en-us/windows/win32/medfound/aac-encoder
  
  
Project: MFPack - FactoryX-HEOS-CLI - Samples   
  
Project location: https://github.com/FactoryXCode/MfPack  
https://sourceforge.net/projects/MFPack  
  
First release date: 05-02-2016  
Final release date: 03/12/2026  
  
Copyright © FactoryX. All rights reserved.

