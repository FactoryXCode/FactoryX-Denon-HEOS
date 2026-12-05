program HEOSRemoteEx;

uses
  Vcl.Forms,
  RDJ.PlaylistDb,
  HeOsPlaylistForm in 'HeOsPlaylistForm.pas' {HEOSPlaylistEditor},
  LWFileBrowserExDlg in 'LWFileBrowserExDlg.pas' {DlgLWFileBrowserEx},
  frmTagEditor in 'frmTagEditor.pas' {frmTagEditor},
  MainForm in 'MainForm.pas' {HEOSForm},
  HEOSRadioForm in 'HEOSRadioForm.pas' {HEOSRadioForm},
  Vcl.Themes,
  Vcl.Styles;

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.Title := 'HEOS Remote Ex 1.1.2';
  Application.CreateForm(THEOSForm, HEOSForm);
  try
    Application.Run;

  finally
    HEOSForm.Free;
    RDJShutdownPlaylistDbFireDAC();
  end;
end.


