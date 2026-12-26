unit uPasien;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  System.UITypes, Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls,
  Vcl.ExtCtrls, Vcl.ComCtrls;

type
  TfrmPasien = class(TForm)
    pnlTop: TPanel;
    pnlForm: TPanel;
    lblNama: TLabel;
    lblJK: TLabel;
    lblUmur: TLabel;
    lblAlamat: TLabel;
    edNama: TEdit;
    cmbJK: TComboBox;
    edUmur: TEdit;
    edAlamat: TEdit;
    pnlList: TPanel;
    lvPasien: TListView;
    gbAksi: TGroupBox;
    BtnSimpan: TButton;
    BtnHapus: TButton;
    BtnBatal: TButton;
    BtnTutup: TButton;
    procedure FormShow(Sender: TObject);
    procedure lvPasienDblClick(Sender: TObject);
    procedure BtnSimpanClick(Sender: TObject);
    procedure BtnHapusClick(Sender: TObject);
    procedure BtnBatalClick(Sender: TObject);
    procedure BtnTutupClick(Sender: TObject);
  private
    EditID: string;
    procedure ResetForm;
    procedure TampilData;
  public
    ModeRegistrasi: Boolean;
    SelectedNamaPasien: string;
  end;

var
  frmPasien: TfrmPasien;

implementation

uses
  uDM, uLibrary;

{$R *.dfm}

procedure TfrmPasien.ResetForm;
begin
  EditID := '';
  edNama.Clear;
  cmbJK.ItemIndex := 0;
  edUmur.Text := '0';
  edAlamat.Clear;
  if ModeRegistrasi then
    BtnSimpan.Caption := '&Daftar & Diagnosa'
  else
    BtnSimpan.Caption := '&Simpan';
  BtnHapus.Enabled := False;
  edNama.SetFocus;
end;

procedure TfrmPasien.TampilData;
var
  Item: TListItem;
begin
  lvPasien.Items.Clear;
  if not CommandSQL(DM.Q1,
    'SELECT kd_pasien, nm_pasien, jk, umur, alamat, tgl_daftar ' +
    'FROM pasien ORDER BY kd_pasien DESC', True) then Exit;

  lvPasien.Items.BeginUpdate;
  try
    DM.Q1.First;
    while not DM.Q1.Eof do
    begin
      Item := lvPasien.Items.Add;
      Item.Caption := DM.Q1.FieldByName('kd_pasien').AsString;
      Item.SubItems.Add(DM.Q1.FieldByName('nm_pasien').AsString);
      Item.SubItems.Add(DM.Q1.FieldByName('jk').AsString);
      Item.SubItems.Add(DM.Q1.FieldByName('umur').AsString);
      Item.SubItems.Add(DM.Q1.FieldByName('alamat').AsString);
      Item.SubItems.Add(DM.Q1.FieldByName('tgl_daftar').AsString);
      DM.Q1.Next;
    end;
  finally
    lvPasien.Items.EndUpdate;
  end;
  AutoFitListView(lvPasien);
end;

procedure TfrmPasien.FormShow(Sender: TObject);
begin
  if ModeRegistrasi then
  begin
    Caption := judul + ' - Registrasi Pasien';
    pnlTop.Caption := 'REGISTRASI PASIEN SEBELUM DIAGNOSA';
  end
  else
  begin
    Caption := judul + ' - Data Pasien';
    pnlTop.Caption := 'DATA PASIEN';
  end;

  SelectedNamaPasien := '';
  TampilData;
  ResetForm;
end;

procedure TfrmPasien.lvPasienDblClick(Sender: TObject);
begin
  if lvPasien.Selected = nil then Exit;

  if ModeRegistrasi then
  begin
    SelectedNamaPasien := lvPasien.Selected.SubItems[0];
    ModalResult := mrOk;
    Exit;
  end;

  EditID := lvPasien.Selected.Caption;
  edNama.Text := lvPasien.Selected.SubItems[0];
  if lvPasien.Selected.SubItems[1] = 'P' then
    cmbJK.ItemIndex := 1
  else
    cmbJK.ItemIndex := 0;
  edUmur.Text := lvPasien.Selected.SubItems[2];
  edAlamat.Text := lvPasien.Selected.SubItems[3];
  BtnSimpan.Caption := '&Ubah';
  BtnHapus.Enabled := True;
  edNama.SetFocus;
end;

procedure TfrmPasien.BtnSimpanClick(Sender: TObject);
var
  JK, UmurStr, SQLText: string;
begin
  if CekNullEdit(edNama, 'Nama Pasien') then Exit;

  if cmbJK.ItemIndex = 1 then JK := 'P' else JK := 'L';
  UmurStr := IntToStr(StrToIntDef(Trim(edUmur.Text), 0));

  if EditID = '' then
  begin
    SQLText := 'INSERT INTO pasien (nm_pasien, jk, umur, alamat, tgl_daftar) VALUES (' +
      QuotedStr(Trim(edNama.Text)) + ', ' +
      QuotedStr(JK) + ', ' +
      UmurStr + ', ' +
      QuotedStr(Trim(edAlamat.Text)) + ', CURDATE())';

    if CommandSQL(DM.Q1, SQLText, False) then
    begin
      if ModeRegistrasi then
      begin
        SelectedNamaPasien := Trim(edNama.Text);
        ModalResult := mrOk;
        Exit;
      end;

      Berhasil('Data pasien berhasil disimpan.');
      TampilData;
      ResetForm;
    end;
  end
  else
  begin
    SQLText := 'UPDATE pasien SET ' +
      'nm_pasien=' + QuotedStr(Trim(edNama.Text)) + ', ' +
      'jk=' + QuotedStr(JK) + ', ' +
      'umur=' + UmurStr + ', ' +
      'alamat=' + QuotedStr(Trim(edAlamat.Text)) +
      ' WHERE kd_pasien=' + QuotedStr(EditID);

    if CommandSQL(DM.Q1, SQLText, False) then
    begin
      Berhasil('Data pasien berhasil diubah.');
      TampilData;
      ResetForm;
    end;
  end;
end;

procedure TfrmPasien.BtnHapusClick(Sender: TObject);
begin
  if EditID = '' then Exit;
  if Tanya('menghapus pasien "' + edNama.Text + '"') then
  begin
    if CommandSQL(DM.Q1, 'DELETE FROM pasien WHERE kd_pasien=' + QuotedStr(EditID), False) then
    begin
      Berhasil('Data pasien berhasil dihapus.');
      TampilData;
      ResetForm;
    end;
  end;
end;

procedure TfrmPasien.BtnBatalClick(Sender: TObject);
begin
  ResetForm;
end;

procedure TfrmPasien.BtnTutupClick(Sender: TObject);
begin
  Close;
end;

end.
