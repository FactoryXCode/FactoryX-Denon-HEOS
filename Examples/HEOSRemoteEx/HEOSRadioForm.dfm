object HEOSRadioForm: THEOSRadioForm
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsSingle
  ClientHeight = 706
  ClientWidth = 812
  Color = 4865081
  Constraints.MinHeight = 735
  Constraints.MinWidth = 818
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWhite
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  FormStyle = fsStayOnTop
  OldCreateOrder = True
  Position = poScreenCenter
  PrintScale = poNone
  Scaled = False
  OnClose = RadioClose
  OnCloseQuery = RadioCloseQuery
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 17
  object lblStatus: TLabel
    Left = 0
    Top = 674
    Width = 812
    Height = 32
    Align = alBottom
    Alignment = taCenter
    AutoSize = False
    Caption = 'Ready.'
    Color = 1254145
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 9889633
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentColor = False
    ParentFont = False
    WordWrap = True
    ExplicitTop = 683
  end
  object pnlTop: TPanel
    Left = 0
    Top = 0
    Width = 812
    Height = 33
    Align = alTop
    BevelOuter = bvNone
    Color = 4865081
    ParentBackground = False
    TabOrder = 0
    OnMouseDown = pnlTopMouseDown
    object Label1: TLabel
      AlignWithMargins = True
      Left = 3
      Top = 3
      Width = 296
      Height = 27
      Align = alLeft
      Alignment = taCenter
      AutoSize = False
      Caption = 'HEOS Remote 1.1.2 - Internet Radio'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clAqua
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      OnMouseDown = Label1MouseDown
    end
    object btnClose: TButton
      Left = 768
      Top = 0
      Width = 44
      Height = 33
      Align = alRight
      Caption = 'X'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
      OnClick = btnCloseClick
    end
    object btnMinimize: TButton
      Left = 724
      Top = 0
      Width = 44
      Height = 33
      Align = alRight
      Caption = '_'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      OnClick = btnMinimizeClick
    end
  end
  object pnlCustomStation: TPanel
    Left = 0
    Top = 33
    Width = 812
    Height = 222
    Align = alTop
    BevelOuter = bvNone
    Color = 4865081
    ParentBackground = False
    TabOrder = 2
    TabStop = True
    object Bevel2: TBevel
      Left = 680
      Top = 54
      Width = 121
      Height = 145
    end
    object Bevel1: TBevel
      Left = 3
      Top = 47
      Width = 804
      Height = 158
      Hint = 
        'Enter a Name and direct audio stream URL, then click Add station' +
        '.'
      ParentShowHint = False
      ShowHint = True
    end
    object lblStationName: TLabel
      Left = 6
      Top = 86
      Width = 60
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Name'
    end
    object lblStationUrl: TLabel
      Left = 6
      Top = 124
      Width = 60
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'URL'
    end
    object lblService: TLabel
      Left = 6
      Top = 16
      Width = 60
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Service'
    end
    object lblStationFeedback: TLabel
      Left = 14
      Top = 57
      Width = 639
      Height = 22
      AutoSize = False
      Caption = 
        'Enter a Name and direct audio stream URL, then click Add station' +
        '.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      WordWrap = True
    end
    object lblLogo: TLabel
      Left = 6
      Top = 162
      Width = 60
      Height = 17
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Logo'
    end
    object edStationName: TEdit
      Left = 72
      Top = 85
      Width = 475
      Height = 25
      Hint = 'Station name'
      BevelInner = bvNone
      BevelKind = bkSoft
      BorderStyle = bsNone
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      MaxLength = 128
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 1
      TextHint = 'Station name'
    end
    object edStationUrl: TEdit
      Left = 72
      Top = 123
      Width = 475
      Height = 25
      Hint = 'http://host:port/stream (direct audio URL)'
      BevelInner = bvNone
      BevelKind = bkSoft
      BorderStyle = bsNone
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      MaxLength = 4096
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 3
      TextHint = 'http://host:port/stream (direct audio URL)'
    end
    object btnAddStation: TButton
      Left = 691
      Top = 98
      Width = 100
      Height = 30
      Caption = 'Add station'
      TabOrder = 2
      WordWrap = True
      OnClick = AddStationClick
    end
    object btnRemoveStation: TButton
      Left = 691
      Top = 61
      Width = 100
      Height = 30
      Caption = 'Remove station'
      TabOrder = 4
      WordWrap = True
      OnClick = RemoveStationClick
    end
    object cbService: TComboBox
      Left = 72
      Top = 13
      Width = 475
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
      TabOrder = 0
      OnChange = SourceChange
    end
    object btnRefresh: TButton
      Left = 553
      Top = 11
      Width = 100
      Height = 30
      Caption = 'Refresh services'
      TabOrder = 5
      OnClick = RefreshClick
    end
    object edLogoUrl: TEdit
      Left = 72
      Top = 161
      Width = 475
      Height = 25
      Hint = 'Logo path'
      BevelInner = bvNone
      BevelKind = bkSoft
      BorderStyle = bsNone
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      MaxLength = 4096
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 6
      TextHint = 'Logo path or image URL'
      OnExit = LogoUrlExit
      OnKeyDown = LogoUrlKeyDown
    end
    object btnAddLogoPath: TButton
      Left = 553
      Top = 159
      Width = 100
      Height = 30
      Caption = 'Logo'
      TabOrder = 7
      WordWrap = True
      OnClick = StationLogoFileClick
    end
  end
  object pnlBrowse: TPanel
    Left = 0
    Top = 255
    Width = 812
    Height = 419
    Align = alClient
    BevelOuter = bvNone
    Color = 4865081
    ParentBackground = False
    TabOrder = 1
    TabStop = True
    object imgStationArtwork: TImage
      Left = 558
      Top = 99
      Width = 248
      Height = 192
      ParentCustomHint = False
      Center = True
      ParentShowHint = False
      Proportional = True
      ShowHint = False
    end
    object lblLocation: TLabel
      Left = 12
      Top = 317
      Width = 537
      Height = 17
      AutoSize = False
      Caption = '-'
    end
    object lblArtworkStatus: TLabel
      Left = 555
      Top = 47
      Width = 252
      Height = 46
      Alignment = taCenter
      AutoSize = False
      Caption = 'Station logo'
      WordWrap = True
    end
    object lblSelectedStation: TLabel
      Left = 555
      Top = 310
      Width = 252
      Height = 73
      Alignment = taCenter
      AutoSize = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -16
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
      WordWrap = True
    end
    object lblPlaying: TLabel
      Left = 0
      Top = 394
      Width = 812
      Height = 25
      Align = alBottom
      Alignment = taCenter
      AutoSize = False
      Caption = 'No radio station started.'
      EllipsisPosition = epEndEllipsis
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
    end
    object Bevel3: TBevel
      Left = 6
      Top = 331
      Width = 543
      Height = 52
    end
    object lvStations: TListView
      Left = 6
      Top = 47
      Width = 543
      Height = 294
      Color = 9216
      Columns = <
        item
          Caption = 'Station / category'
          Width = 440
        end
        item
          Caption = 'Type'
          Width = 140
        end>
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      HideSelection = False
      ReadOnly = True
      RowSelect = True
      ParentFont = False
      PopupMenu = pmStations
      TabOrder = 3
      ViewStyle = vsReport
      OnContextPopup = StationContextPopup
      OnDblClick = OpenItem
      OnSelectItem = SelectionChange
    end
    object btnHome: TButton
      Left = 14
      Top = 347
      Width = 100
      Height = 30
      Caption = 'Home'
      TabOrder = 2
      OnClick = NavigationClick
    end
    object btnBack: TButton
      Left = 120
      Top = 347
      Width = 100
      Height = 30
      Caption = 'Back'
      TabOrder = 4
      OnClick = NavigationClick
    end
    object btnPreviousPage: TButton
      Left = 226
      Top = 347
      Width = 100
      Height = 30
      Caption = 'Previous page'
      TabOrder = 5
      OnClick = NavigationClick
    end
    object btnNextPage: TButton
      Left = 332
      Top = 347
      Width = 100
      Height = 30
      Caption = 'Next page'
      TabOrder = 6
      OnClick = NavigationClick
    end
    object cbCriteria: TComboBox
      Left = 6
      Top = 9
      Width = 166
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
      TabOrder = 0
    end
    object edSearch: TEdit
      Left = 178
      Top = 9
      Width = 369
      Height = 25
      BevelInner = bvNone
      BevelKind = bkSoft
      BorderStyle = bsNone
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      MaxLength = 128
      ParentFont = False
      TabOrder = 1
    end
    object btnSearch: TButton
      Left = 555
      Top = 5
      Width = 100
      Height = 30
      Caption = 'Search'
      TabOrder = 7
      OnClick = SearchClick
    end
    object chkPlayStation: TButton
      Left = 438
      Top = 347
      Width = 100
      Height = 30
      Caption = 'Play station'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clLime
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
      OnClick = PlayStationClick
    end
  end
  object pmStations: TPopupMenu
    OnPopup = StationPopup
    Left = 742
    Top = 268
    object miRemoveStation: TMenuItem
      Caption = 'Remove custom station'
      OnClick = RemoveStationClick
    end
    object miStationLogoFile: TMenuItem
      Caption = 'Choose station logo...'
      OnClick = StationLogoFileClick
    end
    object miStationLogo: TMenuItem
      Caption = 'Station logo URL...'
      OnClick = StationLogoClick
    end
  end
  object PollTimer: TTimer
    Interval = 100
    OnTimer = PollTick
    Left = 500
    Top = 546
  end
end
