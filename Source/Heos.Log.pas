// FactoryX
//
// Copyright: FactoryX. All rights reserved.
//
// Project: HEOS Remote.
// Project location: https://sourceforge.net/projects/MFPack
//                   https://github.com/FactoryXCode/MfPack
// Module: Heos.Log.pas
// Kind: Pascal Unit
// Release date: 24-01-2026
// Language: ENU
//
// Revision Version: 4.1.0
// Description: UTF-8 session logs for application and playback diagnostics.
//
// Company: FactoryX
// Intiator(s): Tony (maXcomX), Carmen (carmenh).
// Contributor(s): Tony Kalf (maXcomX), Carmen (carmenh).
//
//------------------------------------------------------------------------------
// CHANGE LOG
// Date       Person              Reason
// ---------- ------------------- ----------------------------------------------
// 15/11/2026 All                 Eels release  SDK 10.0.28000.2705 (Windows 11)
//------------------------------------------------------------------------------
//
// Remarks: Requires Windows 10 or higher.
//          Please, read documentation carefully!
//
// Related objects: -
// Related projects: MfPackX410
// Known Issues: -
//
// Compiler version: 23 up to 35
// SDK version: 10.0.28000.2705
//
// Todo: -
//
// =============================================================================
// Source: FactoryX.Code
//         HARMAN International (HEOS_CLI_ProtocolSpecification-Version-1.17)
// =============================================================================
//
// LICENSE
//
// The contents of this file are subject to the Mozilla Public License
// Version 2.0 (the "License"); you may not use this file except in
// compliance with the License. You may obtain a copy of the License at
// https://www.mozilla.org/en-US/MPL/2.0/
//
// Software distributed under the License is distributed on an "AS IS"
// basis, WITHOUT WARRANTY OF ANY KIND, either express or implied. See the
// License for the specific language governing rights and limitations
// under the License.
//
// Non commercial users may distribute this sourcecode provided that this
// header is included in full at the top of the file.
// Commercial users are not allowed to distribute this sourcecode as part of
// their product.
//
//==============================================================================
unit Heos.Log;

interface

uses

  {WinApi}
  Winapi.Windows,
  {System}
  System.SysUtils;

type

  THeosLog = class
  private
    FHandle: THandle;
    FFileName: string;
    FErrorText: string;

  public
    constructor Create(const Directory: string);
    destructor Destroy(); override;

    procedure Write(const Text: string);

    property FileName: string read FFileName;
    property ErrorText: string read FErrorText;
  end;

implementation

constructor THeosLog.Create(const Directory: string);
var
  BaseName: string;
  Attempt: Integer;
  Error: DWORD;

begin

  inherited Create();
  FHandle := INVALID_HANDLE_VALUE;

  if not DirectoryExists(Directory) and
     not CreateDirectory(PChar(Directory), nil) then
    begin
      Error := GetLastError();
      FErrorText := 'Cannot create log directory: ' + SysErrorMessage(Error);
      Exit;
    end;

  BaseName := IncludeTrailingPathDelimiter(Directory) + 'HEOSRemote-' +
              FormatDateTime('yyyymmdd-hhnnss-zzz', Now) + '-' +
              IntToStr(GetCurrentProcessId());

  for Attempt := 0 to 99 do
    begin
      FFileName := BaseName;
      if (Attempt > 0) then
        FFileName := FFileName + '-' + IntToStr(Attempt);
      FFileName := FFileName + '.log';

      FHandle := CreateFile(PChar(FFileName),
                             GENERIC_WRITE,
                             FILE_SHARE_READ,
                             nil,
                             CREATE_NEW,
                             FILE_ATTRIBUTE_NORMAL,
                             0);
      if (FHandle <> INVALID_HANDLE_VALUE) then
        Exit;

      Error := GetLastError();
      if (Error <> ERROR_FILE_EXISTS) and (Error <> ERROR_ALREADY_EXISTS) then
        Break;
    end;

  FErrorText := 'Cannot create log file: ' + SysErrorMessage(Error);
end;


destructor THeosLog.Destroy();
begin

  if (FHandle <> INVALID_HANDLE_VALUE) then
    CloseHandle(FHandle);
  inherited;
end;


procedure THeosLog.Write(const Text: string);
var
  Line: string;
  Data: TBytes;
  Offset: Integer;
  Written: DWORD;
  Error: DWORD;

begin

  Line := FormatDateTime('yyyy-mm-dd hh:nn:ss.zzz', Now) + '  ' + Text + sLineBreak;
  OutputDebugString(PChar('[HEOSRemote] ' + Line));

  if (FHandle = INVALID_HANDLE_VALUE) or (FErrorText <> '') then
    Exit;

  Data := TEncoding.UTF8.GetBytes(Line);
  Offset := 0;
  while (Offset < Length(Data)) do
    begin
      if not WriteFile(FHandle,
                        Data[Offset],
                        Length(Data) - Offset,
                        Written,
                        nil) then
        begin
          Error := GetLastError();
          FErrorText := 'Cannot write log file: ' + SysErrorMessage(Error);
          Exit;
        end;

      if (Written = 0) then
        begin
          FErrorText := 'Cannot write log file: no bytes were written.';
          Exit;
        end;

      Inc(Offset, Written);
    end;
end;

end.
