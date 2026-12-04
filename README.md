# HEOS CLI for Delphi

**HEOS CLI**

HEOS CLI for Delphi provides APIs for controlling HEOS-enabled audio devices from Denon and Marantz.
It supports player control, volume and mute, music browsing, queues, playlists, grouping and receiver events.
The APIs use native Windows sockets; no Indy or third-party JSON libraries are needed.

**AVR control**

The AVR API adds receiver power, Main Zone and Zone 2 activation, input selection, volume, mute, balance and tone controls.  
It also provides surround mode and Dynamic EQ commands.  
HEOS playback and AVR settings use separate protocols, with availability depending on the receiver, firmware and music service.  
Tip: Denon/Marantz devices can list their capabillities on demand, implement such to write software for different Denon/Marantz devices when needed.  
``curl.exe "http://192.168.50.86:8080/goform/Deviceinfo.xml``  or 
  
##Remote samples
  
**HEOSRemote**  
  
A simple HEOS remote demonstrates the CLI with standard Delphi VCL components.  
  
![](Pic/SimpleHEOSRemote_s.png) 


  
**HEOSRemote2**  
    
The complete HEOS Remote application adds playlist editing, RDJ Pro playlist import, file streaming and Windows audio streaming.
Its controls and form layouts are included for editing in the Delphi IDE.

**Note:**
Before opening the complete HEOS Remote application in the form designer, install its included custom controls and configure the MfPack source path.
See the [API application build instructions](Examples/HEOSRemote2/README.md).  

![](Pic/HEOSRemote2_s.png) 


  
## Dependencies for Delphi development

- Delphi XE7 up to and including Delphi 13.1.
- Windows 10 22H2 or higher; Win32 and Win64 targets.
- The reusable APIs and standard VCL sample require no MfPack installation.
- [**MfPack**](https://github.com/FactoryXCode/MfPack) is required for the complete HEOS Remote application sample.

## What's included

- **HEOS CLI API** asynchronous commands, replies and events in `Source`.
- **AVR API** receiver and zone controls in `AVR/Source`.
- **Standard VCL remote** HeosRemote](Examples/HeosRemote/README.md).
- **Complete HEOS Remote application using the APIs** [HEOSRemote2](Examples/HEOSRemote2/README.md).

## Documentation

- [Technical paper](TECHNICAL-PAPER.md) architecture, API examples, protocols and build instructions.
- [HEOS command catalog](COMMANDS.md).
- [AVR API documentation](AVR/README.md).
  
Copyright: © FactoryX. All rights reserved.  
  
