object HEOSPlaylistEditor: THEOSPlaylistEditor
  Left = 0
  Top = 0
  Margins.Left = 0
  Margins.Top = 0
  Margins.Right = 0
  Margins.Bottom = 0
  BorderIcons = []
  BorderStyle = bsSizeToolWin
  Caption = 'Playlist Composer'
  ClientHeight = 731
  ClientWidth = 1264
  Color = 5850948
  Constraints.MinHeight = 770
  Constraints.MinWidth = 1280
  DefaultMonitor = dmDesktop
  DoubleBuffered = True
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Tahoma'
  Font.Style = []
  KeyPreview = True
  OldCreateOrder = True
  Position = poScreenCenter
  StyleElements = [seFont, seClient]
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 16
  object pnlTop: TPanel
    Left = 0
    Top = 37
    Width = 1264
    Height = 106
    Align = alTop
    BevelOuter = bvNone
    Color = 5850948
    ParentBackground = False
    TabOrder = 0
    object lblSearch: TLabel
      Left = 15
      Top = 21
      Width = 81
      Height = 21
      Hint = 'Search for a name, title etc.'
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'Search for:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
    end
    object Label1: TLabel
      Left = 15
      Top = 74
      Width = 81
      Height = 21
      Hint = 'Search for a name, title etc.'
      Alignment = taRightJustify
      AutoSize = False
      Caption = 'File:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
    end
    object edtSearch: TEdit
      AlignWithMargins = True
      Left = 102
      Top = 18
      Width = 311
      Height = 27
      Hint = 'Search for a name, title etc.'
      Alignment = taCenter
      AutoSize = False
      BevelInner = bvNone
      BevelKind = bkSoft
      BorderStyle = bsNone
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      TabOrder = 0
    end
    object pnlPlaylist: TPanel
      Left = 639
      Top = 0
      Width = 625
      Height = 106
      Align = alRight
      Color = 5850948
      ParentBackground = False
      TabOrder = 1
      object lblPlaylist: TLabel
        Left = 4
        Top = 19
        Width = 62
        Height = 23
        Alignment = taRightJustify
        AutoSize = False
        Caption = 'Playlist:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
      end
      object lblPlayListDuration: TLabel
        Left = 15
        Top = 72
        Width = 123
        Height = 16
        Caption = 'Playlist Duration: 0'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        Layout = tlCenter
      end
      object cbPlaylists: TComboBox
        Left = 72
        Top = 18
        Width = 321
        Height = 24
        Hint = 'Select a playlist'
        BevelInner = bvNone
        BevelKind = bkSoft
        BevelOuter = bvNone
        Color = 9216
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clAqua
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        TabOrder = 0
        OnChange = cbPlaylistsChange
        OnDblClick = cbPlaylistsDblClick
      end
      object btnNewPlaylist: TButton
        Left = 399
        Top = 13
        Width = 100
        Height = 33
        Hint = 'Add a new playlist.'
        Caption = 'New'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btnNewPlaylistClick
      end
      object btnDeletePlaylist: TButton
        Left = 505
        Top = 13
        Width = 100
        Height = 33
        Hint = 'Delete current playlist'
        Caption = 'Delete'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDeletePlaylistClick
      end
    end
    object edFileName: TEdit
      AlignWithMargins = True
      Left = 102
      Top = 71
      Width = 416
      Height = 26
      Hint = 'Search for an audiofile'
      AutoSize = False
      BevelInner = bvNone
      BevelKind = bkSoft
      BorderStyle = bsNone
      Color = 9216
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -16
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
      ParentShowHint = False
      ReadOnly = True
      ShowHint = True
      TabOrder = 2
      OnMouseDown = edFileNameMouseDown
    end
    object btnSearch: TButton
      Left = 422
      Top = 15
      Width = 100
      Height = 33
      Hint = 'Search in the database for an artist, title etc.'
      Caption = 'Search'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = btnSearchClick
    end
    object btnClearSearch: TButton
      Left = 528
      Top = 15
      Width = 100
      Height = 33
      Hint = 'Settings'
      Caption = 'Clear'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = btnClearSearchClick
    end
    object btnOpenFile: TButton
      Left = 528
      Top = 67
      Width = 100
      Height = 33
      Hint = 'Search for an audiofile.'
      Caption = 'Open File'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = btnOpenFileClick
    end
  end
  object pnlClient: TPanel
    Left = 0
    Top = 143
    Width = 1264
    Height = 559
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 2
    object splLeft: TSplitter
      Left = 636
      Top = 0
      Width = 2
      Height = 559
      Color = 5850948
      MinSize = 5
      ParentColor = False
      ExplicitHeight = 549
    end
    object pnlLibrary: TPanel
      Left = 0
      Top = 0
      Width = 520
      Height = 559
      Align = alLeft
      TabOrder = 0
      object grdLibrary: TStringGrid
        Left = 1
        Top = 1
        Width = 518
        Height = 557
        Margins.Left = 0
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Align = alClient
        Color = 5850948
        DefaultRowHeight = 20
        DoubleBuffered = False
        DrawingStyle = gdsGradient
        FixedColor = 5850948
        FixedCols = 0
        RowCount = 2
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Tahoma'
        Font.Style = []
        GradientEndColor = clGray
        GradientStartColor = 5850948
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goEditing, goRowSelect]
        ParentDoubleBuffered = False
        ParentFont = False
        TabOrder = 0
        OnDblClick = grdLibraryDblClick
        OnMouseDown = grdLibraryMouseDown
        OnSelectCell = grdLibrarySelectCell
        OnSetEditText = grdLibrarySetEditText
      end
    end
    object pnlActions: TPanel
      Left = 520
      Top = 0
      Width = 116
      Height = 559
      Align = alLeft
      Color = 5850948
      ParentBackground = False
      TabOrder = 1
      object btnTagEditor: TButton
        Left = 8
        Top = 14
        Width = 100
        Height = 40
        Hint = 'Search for an audiofile.'
        Caption = 'Tag Editor'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btnTagEditorClick
      end
      object btnAddToPlaylist: TButton
        Left = 8
        Top = 74
        Width = 100
        Height = 40
        Hint = 'Add to playlist.'
        Caption = 'Add'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAddToPlaylistClick
      end
      object btnRemoveFromPlaylist: TButton
        Left = 8
        Top = 120
        Width = 100
        Height = 40
        Hint = 'Remove from playlist.'
        Caption = 'Remove'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btnRemoveFromPlaylistClick
      end
      object btnMoveUp: TButton
        Left = 8
        Top = 176
        Width = 100
        Height = 40
        Hint = 'Move up.'
        Caption = 'Move Up'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btnMoveUpClick
      end
      object btnMoveDown: TButton
        Left = 8
        Top = 222
        Width = 100
        Height = 40
        Hint = 'Move down.'
        Caption = 'Move Down'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btnMoveDownClick
      end
      object btnScanFolder: TButton
        Left = 8
        Top = 301
        Width = 100
        Height = 40
        Hint = 
          'Scan folder inc. subfolders. Note: The database will be preserve' +
          'd, new items will be added.'
        Caption = 'Scan Folder...'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btnScanFolderClick
      end
      object btnCancelScan: TButton
        Left = 8
        Top = 349
        Width = 100
        Height = 40
        Hint = 
          'Scan folder inc. subfolders. Note: The database will be preserve' +
          'd, new items will be added.'
        Caption = 'Cancel Scan'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCancelScanClick
      end
      object btnClearLibrary: TButton
        Left = 8
        Top = 405
        Width = 100
        Height = 40
        Hint = 
          'Scan folder inc. subfolders. Note: The database will be preserve' +
          'd, new items will be added.'
        Caption = 'Clear Library'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        OnClick = btnClearLibraryClick
      end
      object btnClearMissingTracks: TButton
        Left = 8
        Top = 452
        Width = 100
        Height = 40
        Hint = 'Clear missing tracks in the database.'
        Caption = 'Clear Missing Tracks'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        WordWrap = True
        OnClick = btnClearMissingTracksClick
      end
      object btnImportRDJProPlaylist: TButton
        Left = 8
        Top = 507
        Width = 100
        Height = 40
        Hint = 'Import a RDJ Pro playlist.'
        Caption = ' Import  Playlist'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = [fsBold]
        ParentFont = False
        ParentShowHint = False
        ShowHint = True
        WordWrap = True
        OnClick = btnImportRDJProPlaylistClick
      end
    end
    object grdPlaylist: TStringGrid
      Left = 638
      Top = 0
      Width = 626
      Height = 559
      Margins.Left = 0
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alClient
      Color = 5850948
      DefaultRowHeight = 20
      DrawingStyle = gdsGradient
      FixedColor = 5850948
      FixedCols = 0
      RowCount = 2
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      GradientEndColor = clGray
      GradientStartColor = 5850948
      Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goColSizing, goEditing, goRowSelect]
      ParentFont = False
      TabOrder = 2
      OnMouseDown = grdPlaylistMouseDown
    end
  end
  object pnlBottom: TPanel
    Left = 0
    Top = 702
    Width = 1264
    Height = 29
    Align = alBottom
    BevelOuter = bvLowered
    Color = 5850948
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clAqua
    Font.Height = -11
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 1
    object lblStatus: TLabel
      Left = 8
      Top = 7
      Width = 35
      Height = 16
      Caption = 'Ready'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clAqua
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = []
      ParentFont = False
    end
  end
  object pnlCaption: TPanel
    Left = 0
    Top = 0
    Width = 1264
    Height = 37
    Align = alTop
    Color = 4865081
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -13
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 3
    OnMouseDown = pnlCaptionMouseDown
    object lblCaption: TLabel
      Left = 8
      Top = 11
      Width = 114
      Height = 16
      Hint = 'Channel number'
      Margins.Left = 2
      Margins.Top = 2
      Margins.Right = 2
      Margins.Bottom = 2
      Caption = 'Playlist Composer'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Tahoma'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      Layout = tlCenter
      OnMouseDown = pnlCaptionMouseDown
    end
    object btnExit: TButton
      Left = 1216
      Top = 1
      Width = 47
      Height = 35
      Hint = 'Close'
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
      OnClick = btnExitClick
    end
    object btnMinimize: TButton
      Left = 1122
      Top = 1
      Width = 47
      Height = 35
      Hint = 'Minimize'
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
      OnClick = btnMinimizeClick
    end
    object btnMaxNormal: TButton
      Left = 1169
      Top = 1
      Width = 47
      Height = 35
      Hint = 'Maximize/Normal'
      Align = alRight
      Caption = '[]'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
      ParentShowHint = False
      ShowHint = True
      OnClick = btnMaxNormalClick
    end
  end
  object dlgImportRDJProPlaylist: TOpenDialog
    DefaultExt = 'db'
    Filter = 
      'RDJ Pro database (*.db;*.sqlite;*.sqlite3)|*.db;*.sqlite;*.sqlit' +
      'e3|All files (*.*)|*.*'
    Options = [ofHideReadOnly, ofPathMustExist, ofFileMustExist, ofEnableSizing, ofDontAddToRecent]
    Title = 'Select the RDJ Pro playlist database (RDJLibrary.db)'
    Left = 1120
    Top = 624
  end
  object pmImportRDJProPlaylist: TPopupMenu
    AutoHotkeys = maManual
    Left = 1160
    Top = 624
  end
end
