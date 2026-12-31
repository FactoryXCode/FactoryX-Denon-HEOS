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
Open PowerShell and type:
``curl.exe "http://DenonDeviceLANadress(like: 192.168.0.25):8080/goform/Deviceinfo.xml`` or look in to Heos.Discovery.pas, on how to do that by code.
  
## Remote samples
  
**HEOSRemote**  
  
A simple HEOS remote demonstrates the CLI with standard Delphi VCL components.  
  
![](Pic/SimpleHEOSRemote_s.png) 


  
**HEOSRemoteEx**  
  
The complete HEOS Remote application adds playlist editing, RDJ Pro playlist import, file streaming and Windows audio streaming.  
It shows how to implement the complete HEOS and AVR API to build a user friendly interface to control HEOS.  
The sample use standard Delphi controls and no 3th party stuff.  
  
![](Pic/HEOSRemoteEx_s.png) 
  
  
  
## Dependencies for Delphi development

- Delphi XE7 up to and including Delphi 13.1.
- Windows 10 22H2 or higher.
- The reusable APIs and standard VCL sample require no MfPack dependencies.
- [**MfPack**](https://github.com/FactoryXCode/MfPack) is required for the HEOSRemoteEx application sample.

## What's included

- **HEOS CLI API** asynchronous commands, replies and events in `Source`.
- **AVR API** receiver and zone controls in `AVR/Source`.
- **Standard VCL remote** [HeosRemote](Examples/HeosRemote/README.md).
- **Complete HEOS Remote application using the APIs** [HEOSRemoteEx](Examples/HEOSRemoteEx/README.md).

## Documentation

- [Technical paper](TECHNICAL-PAPER.md) architecture, API examples, protocols and build instructions.
- [HEOS command catalog](COMMANDS.md).
- [AVR API documentation](AVR/README.md).
  
  
### [DOWNLOAD this version of HEOS CLI for Delphi](https://github.com/FactoryXCode/FactoryX-Denon-HEOS/archive/refs/heads/main.zip)  


    
Copyright: © FactoryX. All rights reserved.  
  
