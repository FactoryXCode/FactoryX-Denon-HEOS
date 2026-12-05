object HEOSForm: THEOSForm
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'HEOS Remote 1.1.2'
  ClientHeight = 706
  ClientWidth = 806
  Color = 4865081
  Constraints.MinHeight = 735
  Constraints.MinWidth = 812
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWhite
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  OldCreateOrder = True
  Position = poScreenCenter
  Scaled = False
  OnCloseQuery = MainCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 17
  object pnlSettings: TPanel
    Left = 0
    Top = 39
    Width = 806
    Height = 667
    Align = alClient
    Color = 5850948
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 801
    ExplicitHeight = 590
    object AddressLabel: TLabel
      Left = 42
      Top = 24
      Width = 97
      Height = 22
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Receiver IPv4:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object FStatus: TLabel
      Left = 1
      Top = 464
      Width = 804
      Height = 36
      Align = alBottom
      AutoSize = False
      Caption = 
        'Ready. Click Read status to connect. Status values are snapshots' +
        '; they do not update automatically.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      WordWrap = True
      ExplicitLeft = 7
      ExplicitTop = 277
      ExplicitWidth = 788
    end
    object PcAddressLabel: TLabel
      Left = 19
      Top = 189
      Width = 118
      Height = 17
      Caption = 'PC IP (blank = auto):'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object PortLabel: TLabel
      Left = 273
      Top = 189
      Width = 62
      Height = 17
      Caption = 'HTTP port:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label1: TLabel
      Left = 40
      Top = 64
      Width = 97
      Height = 22
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Select Source:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Bevel9: TBevel
      Left = 18
      Top = 249
      Width = 411
      Height = 65
    end
    object Label10: TLabel
      Left = 28
      Top = 240
      Width = 97
      Height = 22
      Alignment = taCenter
      AutoSize = False
      Caption = 'AAC Settings'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Transparent = False
    end
    object Label11: TLabel
      Left = 28
      Top = 277
      Width = 81
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Bit Rate:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label12: TLabel
      Left = 224
      Top = 277
      Width = 81
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Channels:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object edHost: TEdit
      Left = 143
      Top = 22
      Width = 190
      Height = 25
      Hint = 'Find the HEOS receiver'#39's IP in the receiver'
      BevelInner = bvNone
      BevelKind = bkSoft
      BevelOuter = bvRaised
      BorderStyle = bsNone
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
    end
    object cbxHEOSDevices: TComboBox
      Left = 339
      Top = 21
      Width = 290
      Height = 25
      BevelInner = bvNone
      BevelKind = bkSoft
      BevelOuter = bvNone
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 1
      OnChange = HEOSDeviceChange
    end
    object PcAddressEdit: TEdit
      Left = 143
      Top = 189
      Width = 110
      Height = 25
      BevelInner = bvNone
      BevelKind = bkSoft
      BevelOuter = bvRaised
      BorderStyle = bsNone
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 2
      TextHint = '225.225.225.225'
    end
    object StreamPortEdit: TEdit
      Left = 339
      Top = 189
      Width = 90
      Height = 25
      AutoSize = False
      BevelInner = bvNone
      BevelKind = bkSoft
      BevelOuter = bvRaised
      BorderStyle = bsNone
      Color = 9216
      Ctl3D = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      NumbersOnly = True
      ParentCtl3D = False
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      TabOrder = 3
      Text = '8890'
      TextHint = '8890'
    end
    object FSource: TComboBox
      Left = 143
      Top = 61
      Width = 285
      Height = 25
      BevelInner = bvNone
      BevelKind = bkSoft
      BevelOuter = bvNone
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ItemIndex = 0
      ParentFont = False
      TabOrder = 4
      Text = 'TV Audio'
      Items.Strings = (
        'TV Audio'
        'Blu-ray'
        'Game'
        'Media Player'
        'CBL/SAT'
        'CD'
        'Tuner (DAB/FM)'
        'HEOS / Network')
    end
    object memFLog: TMemo
      Left = 1
      Top = 500
      Width = 804
      Height = 166
      Align = alBottom
      Color = 4410626
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 9889633
      Font.Height = -12
      Font.Name = 'Consolas'
      Font.Style = []
      Lines.Strings = (
        
          'Native Windows sockets. AVR port 23; HEOS port 1255. No capture ' +
          'on startup.')
      ParentFont = False
      ReadOnly = True
      ScrollBars = ssVertical
      TabOrder = 5
      ExplicitTop = 423
      ExplicitWidth = 799
    end
    object ComboBox1: TComboBox
      Left = 115
      Top = 274
      Width = 101
      Height = 25
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ItemIndex = 3
      ParentFont = False
      TabOrder = 10
      Text = '192 Kbps'
      OnChange = AacSettingsChange
      Items.Strings = (
        '96   Kbps'
        '128 Kbps'
        '160 Kbps'
        '192 Kbps')
    end
    object ComboBox2: TComboBox
      Left = 311
      Top = 274
      Width = 99
      Height = 25
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ItemIndex = 0
      ParentFont = False
      TabOrder = 12
      Text = 'Stereo'
      OnChange = AacSettingsChange
      Items.Strings = (
        'Stereo'
        'Mono')
    end
    object btnFindHEOSDevice: TButton
      Left = 635
      Top = 20
      Width = 104
      Height = 28
      Caption = 'Find Devices'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      OnClick = FindHEOSDeviceClick
    end
    object btnSelectInput: TButton
      Tag = 7
      Left = 438
      Top = 60
      Width = 104
      Height = 28
      Caption = 'Select input'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = ActionClick
    end
    object btnWebInterface: TButton
      Left = 143
      Top = 141
      Width = 104
      Height = 28
      Caption = 'Web interface'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      OnClick = BrowserClick
    end
    object btnReadStatus: TButton
      Left = 253
      Top = 141
      Width = 104
      Height = 28
      Caption = 'Read status'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
      OnClick = ActionClick
    end
    object chkPlayListAutoNext: TCheckBox
      Left = 143
      Top = 98
      Width = 135
      Height = 25
      Caption = 'Auto-next'
      Checked = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      State = cbChecked
      TabOrder = 11
    end
  end
  object pnlPlay: TPanel
    Left = 0
    Top = 39
    Width = 806
    Height = 667
    Align = alClient
    Color = 4865081
    DoubleBuffered = True
    ParentBackground = False
    ParentDoubleBuffered = False
    TabOrder = 1
    ExplicitLeft = 1
    ExplicitWidth = 801
    ExplicitHeight = 590
    object Bevel3: TBevel
      Left = 429
      Top = 31
      Width = 370
      Height = 71
    end
    object Bevel6: TBevel
      Left = 12
      Top = 31
      Width = 127
      Height = 584
    end
    object Bevel7: TBevel
      Left = 145
      Top = 31
      Width = 278
      Height = 584
    end
    object Bevel5: TBevel
      Left = 429
      Top = 579
      Width = 370
      Height = 36
    end
    object Bevel1: TBevel
      Left = 429
      Top = 120
      Width = 370
      Height = 71
    end
    object lblDuration: TLabel
      Left = 439
      Top = 587
      Width = 105
      Height = 17
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Caption = 'Duration: 00:00:00'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblPlayed: TLabel
      Left = 563
      Top = 587
      Width = 93
      Height = 17
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Caption = 'Played: 00:00:00'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblVolumePerc: TLabel
      Left = 47
      Top = 44
      Width = 50
      Height = 15
      Alignment = taCenter
      AutoSize = False
      Caption = '0%'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clAqua
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object lblVol: TLabel
      Left = 21
      Top = 23
      Width = 58
      Height = 16
      Hint = 'Channel volume'
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Alignment = taCenter
      AutoSize = False
      Caption = 'Volume'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
      Layout = tlCenter
    end
    object Bevel2: TBevel
      Left = 429
      Top = 321
      Width = 370
      Height = 71
    end
    object lblZones: TLabel
      Left = 439
      Top = 314
      Width = 51
      Height = 13
      Hint = 'Zone'#39's'
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Alignment = taCenter
      AutoSize = False
      Caption = 'Zone'#39's'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = False
      Transparent = False
      Layout = tlCenter
    end
    object lblBalance: TLabel
      Left = 236
      Top = 368
      Width = 101
      Height = 17
      Alignment = taCenter
      AutoSize = False
      Caption = 'Balance: Centre'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Label2: TLabel
      Left = 155
      Top = 371
      Width = 47
      Height = 13
      Hint = 'Channel volume'
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Alignment = taCenter
      AutoSize = False
      Caption = 'Left'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Layout = tlCenter
    end
    object Label3: TLabel
      Left = 369
      Top = 371
      Width = 47
      Height = 13
      Hint = 'Channel volume'
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Alignment = taCenter
      AutoSize = False
      Caption = 'Right'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Layout = tlCenter
    end
    object lblBass: TLabel
      Left = 209
      Top = 45
      Width = 59
      Height = 17
      Alignment = taCenter
      AutoSize = False
      Caption = '0 dB'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object lblTreble: TLabel
      Left = 311
      Top = 45
      Width = 51
      Height = 17
      Alignment = taCenter
      AutoSize = False
      Caption = '0 dB'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object lblToneStatus: TLabel
      Left = 150
      Top = 572
      Width = 266
      Height = 37
      Alignment = taCenter
      AutoSize = False
      Caption = 'Receiver tone settings ...'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clAqua
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object Bevel4: TBevel
      Left = 429
      Top = 210
      Width = 370
      Height = 372
    end
    object Label4: TLabel
      Left = 153
      Top = 23
      Width = 112
      Height = 16
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Alignment = taCenter
      AutoSize = False
      Caption = 'Tone and balance'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
      Layout = tlCenter
    end
    object Label5: TLabel
      Left = 439
      Top = 23
      Width = 42
      Height = 16
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Alignment = taCenter
      AutoSize = False
      Caption = 'Play'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
      Layout = tlCenter
    end
    object lblSeekTime: TLabel
      Left = 12
      Top = 1
      Width = 58
      Height = 17
      Caption = ' 00:00:00 '
      Color = clInfoBk
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clInfoText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = False
      Visible = False
    end
    object Label6: TLabel
      Left = 439
      Top = 109
      Width = 56
      Height = 16
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Alignment = taCenter
      AutoSize = False
      Caption = 'Playlist'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
      Layout = tlCenter
    end
    object Label7: TLabel
      Left = 439
      Top = 200
      Width = 56
      Height = 16
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Alignment = taCenter
      AutoSize = False
      Caption = 'Overall'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
      Layout = tlCenter
    end
    object Label8: TLabel
      Left = 214
      Top = 273
      Width = 49
      Height = 17
      Alignment = taCenter
      AutoSize = False
      Caption = 'Bass'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object Label9: TLabel
      Left = 313
      Top = 273
      Width = 49
      Height = 17
      Alignment = taCenter
      AutoSize = False
      Caption = 'Treble'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object lblStreamInfo: TLabel
      Left = 1
      Top = 626
      Width = 804
      Height = 40
      Align = alBottom
      Alignment = taCenter
      AutoSize = False
      Caption = 
        'Choose an audio file, start Windows sound, play a playlist or st' +
        'ream a radio station. '
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 9889633
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = False
      WordWrap = True
      OnMouseDown = lblStreamInfoMouseDown
    end
    object lblDynamicVolume: TLabel
      Left = 546
      Top = 223
      Width = 96
      Height = 17
      Caption = 'Dynamic Volume'
    end
    object btnMute: TButton
      Left = 41
      Top = 549
      Width = 64
      Height = 50
      Caption = 'Mute'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 0
      OnClick = ActionClick
    end
    object btnStreamWinAudio: TButton
      Left = 438
      Top = 44
      Width = 64
      Height = 50
      Caption = 'Stream Windows'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 18
      WordWrap = True
      OnClick = btnStreamWinAudioClick
    end
    object btnRadio: TButton
      Left = 508
      Top = 44
      Width = 64
      Height = 50
      Caption = 'Radio'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 1
      OnClick = RadioClick
    end
    object btnLoadFile: TButton
      Left = 578
      Top = 44
      Width = 64
      Height = 50
      Caption = ' Load  File'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      WordWrap = True
      OnClick = BrowseMusicClick
    end
    object btnPlayPause: TButton
      Left = 654
      Top = 44
      Width = 64
      Height = 50
      Caption = 'Play'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 3
      OnClick = PlayPauseClick
    end
    object btnStop: TButton
      Tag = 4
      Left = 724
      Top = 44
      Width = 64
      Height = 50
      Caption = 'Stop'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 4
      OnClick = StreamClick
    end
    object btnPlayList: TButton
      Left = 438
      Top = 132
      Width = 64
      Height = 50
      Caption = 'Playlist'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 5
      OnClick = PlaylistClick
    end
    object btnPrevious: TButton
      Tag = -1
      Left = 508
      Top = 132
      Width = 64
      Height = 50
      Caption = '< Prev'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 6
      WordWrap = True
      OnClick = TrackClick
    end
    object btnNext: TButton
      Tag = 1
      Left = 578
      Top = 132
      Width = 64
      Height = 50
      Caption = 'Next >'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 7
      OnClick = TrackClick
    end
    object btnShuffle: TButton
      Left = 724
      Top = 132
      Width = 64
      Height = 50
      Caption = 'Shuffle'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 8
      OnClick = QueueModeClick
    end
    object cbxDynamicVolume: TComboBox
      Left = 546
      Top = 254
      Width = 125
      Height = 25
      Hint = 'Automatic loudness leveling: Off, Light, Medium or Heavy.'
      Style = csDropDownList
      Color = 9216
      Enabled = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 20
      OnChange = DynamicVolumeChange
      Items.Strings = (
        'Off'
        'Light'
        'Medium'
        'Heavy')
    end
    object chkDynamicEq: TCheckBox
      Left = 439
      Top = 222
      Width = 98
      Height = 21
      Hint = 'Audyssey Dynamic EQ. Turn off to use manual bass and treble.'
      Caption = 'Dynamic EQ'
      Enabled = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 19
      OnClick = DynamicEqClick
    end
    object chkTone: TButton
      Left = 439
      Top = 254
      Width = 64
      Height = 50
      Caption = 'Tone'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 9
      OnClick = ToneClick
    end
    object btnLoop: TButton
      Left = 724
      Top = 254
      Width = 64
      Height = 50
      Caption = 'Loop'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 10
      OnClick = QueueModeClick
    end
    object btnMainZone: TButton
      Left = 439
      Top = 334
      Width = 64
      Height = 50
      Caption = 'Main zone'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 11
      WordWrap = True
      OnClick = ZoneClick
    end
    object btnZone2: TButton
      Left = 508
      Top = 334
      Width = 64
      Height = 50
      Caption = 'Zone 2'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 12
      WordWrap = True
      OnClick = ZoneClick
    end
    object pbProgress: TProgressBar
      Left = 1
      Top = 1
      Width = 804
      Height = 17
      Align = alTop
      BarColor = 4865081
      BackgroundColor = 4865081
      TabOrder = 13
      OnMouseMove = pbProgressMouseMove
      OnMouseUp = pbProgressMouseUp
      ExplicitWidth = 799
    end
    object tbVolume: TTrackBar
      Left = 48
      Top = 71
      Width = 49
      Height = 472
      Hint = 'Main volume: receiver scale 0.0 to 98.0, in steps of 0.5'
      Max = 196
      Orientation = trVertical
      ParentShowHint = False
      Frequency = 10
      ShowHint = True
      ShowSelRange = False
      TabOrder = 14
      ThumbLength = 30
      TickMarks = tmBoth
      OnChange = VolumeChange
    end
    object tbBass: TTrackBar
      Left = 210
      Top = 71
      Width = 49
      Height = 189
      Hint = 'Bass -6 to +6 dB. Double-click to reset to 0 dB.'
      Max = 6
      Min = -6
      Orientation = trVertical
      ParentShowHint = False
      ShowHint = True
      ShowSelRange = False
      TabOrder = 15
      ThumbLength = 30
      TickMarks = tmBoth
      OnChange = ToneChange
    end
    object tbTreble: TTrackBar
      Left = 307
      Top = 71
      Width = 49
      Height = 190
      Hint = 'Bass -6 to +6 dB. Double-click to reset to 0 dB.'
      Max = 6
      Min = -6
      Orientation = trVertical
      ParentShowHint = False
      ShowHint = True
      ShowSelRange = False
      TabOrder = 16
      ThumbLength = 30
      TickMarks = tmBoth
      OnChange = ToneChange
    end
    object tbBalance: TTrackBar
      Left = 161
      Top = 317
      Width = 242
      Height = 49
      Hint = 
        'Left / Centre / Right. Double-click to restore the original chan' +
        'nel levels.'
      Max = 24
      Min = -24
      ParentShowHint = False
      Frequency = 3
      ShowHint = True
      ShowSelRange = False
      TabOrder = 17
      ThumbLength = 30
      TickMarks = tmBoth
      OnChange = BalanceChange
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 806
    Height = 39
    Align = alTop
    BevelOuter = bvNone
    Color = 4865081
    ParentBackground = False
    ParentShowHint = False
    ShowHint = True
    TabOrder = 2
    OnMouseDown = Panel3MouseDown
    ExplicitWidth = 801
    object imgLogo: TImage
      Left = 0
      Top = 0
      Width = 105
      Height = 39
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Align = alLeft
      Picture.Data = {
        0A544A504547496D6167651C040000FFD8FFE000104A46494600010101012C01
        2C0000FFDB0043000A07070807060A0808080B0A0A0B0E18100E0D0D0E1D1516
        1118231F2524221F2221262B372F26293429212230413134393B3E3E3E252E44
        49433C48373D3E3BFFDB0043010A0B0B0E0D0E1C10101C3B2822283B3B3B3B3B
        3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B3B
        3B3B3B3B3B3B3B3B3B3B3B3B3BFFC00011080020007803012200021101031101
        FFC4001F0000010501010101010100000000000000000102030405060708090A
        0BFFC400B5100002010303020403050504040000017D01020300041105122131
        410613516107227114328191A1082342B1C11552D1F02433627282090A161718
        191A25262728292A3435363738393A434445464748494A535455565758595A63
        6465666768696A737475767778797A838485868788898A92939495969798999A
        A2A3A4A5A6A7A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6
        D7D8D9DAE1E2E3E4E5E6E7E8E9EAF1F2F3F4F5F6F7F8F9FAFFC4001F01000301
        01010101010101010000000000000102030405060708090A0BFFC400B5110002
        0102040403040705040400010277000102031104052131061241510761711322
        328108144291A1B1C109233352F0156272D10A162434E125F11718191A262728
        292A35363738393A434445464748494A535455565758595A636465666768696A
        737475767778797A82838485868788898A92939495969798999AA2A3A4A5A6A7
        A8A9AAB2B3B4B5B6B7B8B9BAC2C3C4C5C6C7C8C9CAD2D3D4D5D6D7D8D9DAE2E3
        E4E5E6E7E8E9EAF2F3F4F5F6F7F8F9FAFFDA000C03010002110311003F00F30A
        2AD7D89BD68FB0B7A9AC7991DBECA7D8AB456C2E8B07960BCF267BED0294E8F6
        A7A4D28FA8151ED62752CBB10FA7E263515A371A5792E02CBBC119E98A87EC0D
        EA6A94E2CC2586A917668A9455BFB037A9A3EC0DEA68E644FB09F62A5156CD8B
        0EE693EC4DEA68E642F633EC55A2ADFD81BD4D1F606F5347321FB19F62A5156F
        EC2DEA693EC2DEA68E642F633EC564FBEBF5A2ACFD89BD4D149B4CD69A9C15AC
        6E2DBA93CF4A25F2225E1413EF59EDAA6785C7D335035DB48D96E9FEF0AE6B33
        DE8FB28EC8B8D72D9EBF85396EBD4567194F6FFD0850B29CF38C7FBC28E53555
        8DA4293E31C9A90DB606702B1A3BA68DC329008FF6AAFA6AC98F9BAFA022A754
        3B529BBB2CFD9D7D29CD3C4871B47E554A4D4908F93BFB8AA8D72492723FEFA1
        459BDC69D3A7F09AE6486552BF283F4A6790BE95942E718391FF007D0AB09A82
        8032C3F31459AD8997B39BBC8D0DD1C29820139A05C4478217F2ACA96F779CEE
        1FF7D0A8C5C7B8FF00BE851CA5FB48AD11AE614624AE08A416E0939200AA115F
        0418247FDF429EFA8C7B701C7E629FBC62E14B7B16CDBAFF000F345678D45579
        DFFAD155EF19B8D267FFD9}
      Stretch = True
      Transparent = True
      OnMouseDown = imgLogoMouseDown
      ExplicitLeft = 2
      ExplicitHeight = 51
    end
    object lblFrmCaption: TLabel
      Left = 3
      Top = 0
      Width = 100
      Height = 15
      ParentCustomHint = False
      Alignment = taCenter
      AutoSize = False
      Caption = 'HEOS Remote'
      Color = 4865081
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clAqua
      Font.Height = -11
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentColor = False
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Transparent = True
    end
    object btnSettings: TButton
      Left = 335
      Top = 10
      Width = 111
      Height = 33
      Hint = 'Settings'
      Caption = 'Settings'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = SettingsClick
    end
    object btnPlayer: TButton
      Left = 113
      Top = 10
      Width = 111
      Height = 33
      Caption = 'Player Console'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = PlayerClick
    end
    object DnButton2: TButton
      Left = 224
      Top = 10
      Width = 111
      Height = 33
      Hint = 'Playlist editor'
      Caption = 'Playlist'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 2
      OnClick = PlaylistClick
    end
    object btnClose: TButton
      Left = 762
      Top = 0
      Width = 44
      Height = 39
      Align = alRight
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clRed
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      OnClick = btnCloseClick
      ExplicitLeft = 757
    end
    object btnMinimize: TButton
      Left = 718
      Top = 0
      Width = 44
      Height = 39
      Align = alRight
      Caption = '_'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBtnText
      Font.Height = -13
      Font.Name = 'Wide Latin'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 4
      OnClick = btnMinimizeClick
      ExplicitLeft = 713
    end
  end
  object VolumeTimer: TTimer
    Enabled = False
    Interval = 150
    OnTimer = VolumeTick
    Left = 748
    Top = 458
  end
  object StreamTimer: TTimer
    Interval = 500
    OnTimer = StreamTick
    Left = 588
    Top = 458
  end
  object pmPlaylists: TPopupMenu
    AutoHotkeys = maManual
    OnPopup = PlaylistPopup
    Left = 524
    Top = 458
  end
  object StreamActionTimer: TTimer
    Enabled = False
    Interval = 25
    OnTimer = StreamActionTick
    Left = 668
    Top = 458
  end
  object SeekHintTimer: TTimer
    Enabled = False
    Interval = 75
    OnTimer = SeekHintTick
    Left = 452
    Top = 456
  end
end
