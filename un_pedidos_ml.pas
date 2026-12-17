unit un_pedidos_ml;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, ExtCtrls, DB, StdCtrls, sPanel, sSpeedButton, sLabel,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.Buttons, ComCtrls, ImgList, frxClass, frxDBSet, frxExportPDF, frxExportBaseDialog;

type
  TFrPedidosML = class(TForm)
    Panel1: tsPanel;
    btImprimir: TsSpeedButton;
    lbPeriodo: TsLabel;
    dtInicial: TDateTimePicker;
    lbAte: TsLabel;
    dtFinal: TDateTimePicker;
    lbStatus: TsLabel;
    cbStatus: TComboBox;
    Panel2: tsPanel;
    btAtualizar: TsSpeedButton;
    lbTotal: TsLabel;
    dgPedidos: TDBGrid;
    dsPedidos: TDataSource;
    qPedidos: TFDQuery;
    qPedidosnumdoc: TIntegerField;
    qPedidosbuyer_name: TStringField;
    qPedidostotal_amount: TBCDField;
    qPedidostaxa_ml: TBCDField;
    qPedidostaxa_frete: TBCDField;
    qPedidostem_danfe: TStringField;
    qPedidostem_etiq: TStringField;
    ImageListGrid: TImageList;
    qPedidosdata_fechamento: TSQLTimeStampField;
    qPedidosstatus: TStringField;
    fR_RELATORIO: TfrxReport;
    frxPDFExport1: TfrxPDFExport;
    frxDBDataset1: TfrxDBDataset;
    qPedidosmargem: TBCDField;
    qPedidostot_liquido: TBCDField;
    qPedidoscusto: TFMTBCDField;
    procedure FormShow(Sender: TObject);
    procedure btAtualizarClick(Sender: TObject);
    procedure btImprimirClick(Sender: TObject);
    procedure dgPedidosDrawColumnCell(Sender: TObject; const Rect: TRect;
      DataCol: Integer; Column: TColumn; State: TGridDrawState);
    procedure dgPedidosCellClick(Column: TColumn);
    procedure dgPedidosMouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure dgPedidosDblClick(Sender: TObject);
  private
    FOrdemCampo: string;
    FOrdemDesc: Boolean;
    edtComprador: TEdit;
    lbComprador: TLabel;
    procedure CarregaPedidos;
    function ColunaEm(X, Y: Integer): TColumn;
    procedure CriaFiltroComprador;
    procedure edtCompradorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure OrdenaPorColuna(const campo: string);
    function OrdemSQL: string;
    procedure DesenhaIcone(const R: TRect; danfe: Boolean);
    procedure ImprimirDanfe(numdoc: Integer);
    procedure ImprimirEtiqueta(numdoc: Integer);
    procedure ImprimirPedidos(PDF: Boolean);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FrPedidosML: TFrPedidosML;

implementation

uses Un_dao, Un_dm, IdFTPCommon, ShellAPI, UnPri, Un_vendas_industria2;

{$R *.dfm}

procedure TFrPedidosML.CarregaPedidos;
var
  filtroStatus, filtroComprador, comprador: string;
begin
  comprador := '';
  if Assigned(edtComprador) then
    comprador := Trim(edtComprador.Text);
  if comprador = '' then
    filtroComprador := ''
  else
    filtroComprador := ' and upper(m.buyer_name) like ''%' +
      StringReplace(UpperCase(comprador), '''', '''''', [rfReplaceAll]) + '%'' ';
  if cbStatus.ItemIndex <= 0 then
    filtroStatus := ''
  else
    filtroStatus := ' and v.faturado = ' + IntToStr(cbStatus.ItemIndex - 1);
  try
    qPedidos.Close;
    qPedidos.SQL.Text :=
      ' select '+
      '   q.numdoc, '+
      '   q.buyer_name, '+
      '   q.total_amount, '+
      '   q.taxa_ml, '+
      '   q.taxa_frete, '+
      '   q.data_fechamento, '+
      '   q.status, '+
      '   q.tem_danfe, '+
      '   q.tem_etiq, '+
      '   q.tot_liquido, '+
      '   q.custo, '+
      '   cast(case when q.custo > 0 '+
      '        then (((q.tot_liquido - q.taxa_frete - q.taxa_ml - q.custo) / (q.custo + q.taxa_frete + q.taxa_ml)) * 100) '+
      '        else 0 '+
      '   end as numeric(15,2)) margem '+
      ' from '+
      '   (  '+
      '      select '+
      '        m.numdoc, '+
      '        cast(upper(m.buyer_name) as varchar(200)) buyer_name, '+
      '        m.total_amount, '+
      '        m.taxa_ml, '+
      '        m.taxa_frete, '+
      '        m.data_fechamento, '+
      '        cast(case v.faturado when 0 then ''FATURAR''   '+
      '                             when 1 then ''FATURADO''  '+
      '                             when 2 then ''CANCELADO'' '+
      '             end as varchar(100)) status, '+
      '        v.tot_liquido, '+
      '        (select sum(p.custo_total * vc.qtd) '+
      '         from vendas2 vc '+
      '         inner join produto p on p.cod_produto = vc.cod_produto '+
      '         where vc.numdoc = v.NUMDOC) custo, '+
      '         cast(case when v.chave_nfe is not null then 1 else 0 end as varchar(50)) tem_danfe, ' +
      '         (select cast(count(*) as varchar(50)) from ml_nfe_envio e where e.numdoc = m.numdoc and e.etiqueta is not null) tem_etiq ' +
      '   from ml_pedido m '+
      '   inner join vendas1 v on v.numdoc = m.numdoc '+
      '   where cast(m.data_fechamento as date) between ' +
      '         cast(''' + FormatDateTime('yyyy-mm-dd', dtInicial.Date) + ''' as date) and ' +
      '         cast(''' + FormatDateTime('yyyy-mm-dd', dtFinal.Date) + ''' as date)' + filtroStatus + filtroComprador + ' ' +
      '   ) q '+
      '   order by '+ OrdemSQL;
    qPedidos.Open;
    qPedidosmargem.DisplayFormat := '0.00"%"';
    lbTotal.Caption := 'Registros: ' + IntToStr(qPedidos.RecordCount);
  except
    on E: Exception do
      ShowMessage('Erro ao carregar pedidos do Mercado Livre: ' + E.Message);
  end;
end;

procedure TFrPedidosML.dgPedidosDrawColumnCell(Sender: TObject; const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  status: string;
  Field: TField;
begin
  Field := Column.Field;

  if (Field <> nil) and ((Field.FieldName = 'tem_danfe') or (Field.FieldName = 'tem_etiq')) then
  begin
    if gdSelected in State then
      dgPedidos.Canvas.Brush.Color := clHighlight
    else
      dgPedidos.Canvas.Brush.Color := clWindow;
    dgPedidos.Canvas.FillRect(Rect);
    if StrToIntDef(Field.AsString, 0) > 0 then
      DesenhaIcone(Rect, Field.FieldName = 'tem_danfe');
    Exit;
  end;
  dgPedidos.Canvas.Font.Color := clWindowText;

  status := qPedidosstatus.AsString;

  if status = 'FATURADO' then
  begin
    if gdSelected in State then
    begin
      dgPedidos.Canvas.Font.Color := clWhite;
      dgPedidos.Canvas.Brush.Color := clNavy;
    end
    else
    begin
      dgPedidos.Canvas.Font.Color := clNavy;
      dgPedidos.Canvas.Brush.Color := clWhite;
    end;
  end
  else if status = 'À FATURAR' then
  begin
    if gdSelected in State then
    begin
      dgPedidos.Canvas.Font.Color := clWhite;
      dgPedidos.Canvas.Brush.Color := clTeal;
    end
    else
    begin
      dgPedidos.Canvas.Font.Color := clTeal;
      dgPedidos.Canvas.Brush.Color := clWhite;
    end;
  end
  else if status = 'CANCELADO' then
  begin
    if gdSelected in State then
    begin
      dgPedidos.Canvas.Font.Color := clWhite;
      dgPedidos.Canvas.Brush.Color := clGray;
    end
    else
    begin
      dgPedidos.Canvas.Font.Color := clGray;
      dgPedidos.Canvas.Brush.Color := clWhite;
    end;
  end;
  dgPedidos.DefaultDrawColumnCell(Rect, DataCol, Column, State);
end;

procedure TFrPedidosML.CriaFiltroComprador;
begin
  FOrdemCampo := 'numdoc';
  FOrdemDesc := True;

  lbComprador := TLabel.Create(Self);
  lbComprador.Parent := cbStatus.Parent;
  lbComprador.Caption := 'Comprador:';
  lbComprador.Left := cbStatus.Left + cbStatus.Width + 16;
  lbComprador.Top := cbStatus.Top + 4;

  edtComprador := TEdit.Create(Self);
  edtComprador.Parent := cbStatus.Parent;
  edtComprador.Left := lbComprador.Left + lbComprador.Width + 4;
  edtComprador.Top := cbStatus.Top;
  edtComprador.Width := 240;
  edtComprador.CharCase := ecUpperCase;
  edtComprador.OnKeyDown := edtCompradorKeyDown;
end;

procedure TFrPedidosML.edtCompradorKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  // Enter aplica o filtro de comprador
  if Key = VK_RETURN then
  begin
    Key := 0;
    CarregaPedidos;
  end;
end;

function TFrPedidosML.OrdemSQL: string;
begin
  if FOrdemCampo = '' then
  begin
    Result := 'numdoc desc';
    Exit;
  end;
  Result := FOrdemCampo;
  if FOrdemDesc then
    Result := Result + ' desc';
end;

procedure TFrPedidosML.OrdenaPorColuna(const campo: string);
begin
  // so colunas conhecidas do SELECT, para nao montar SQL com texto livre
  if not ((campo = 'numdoc') or (campo = 'data_fechamento') or (campo = 'buyer_name') or
    (campo = 'total_amount') or (campo = 'taxa_ml') or (campo = 'taxa_frete') or
    (campo = 'status') or (campo = 'tem_danfe') or (campo = 'tem_etiq')) then
    Exit;

  // mesmo titulo: inverte; titulo novo: ascendente
  if SameText(FOrdemCampo, campo) then
    FOrdemDesc := not FOrdemDesc
  else
  begin
    FOrdemCampo := campo;
    FOrdemDesc := False;
  end;
  CarregaPedidos;
end;

procedure TFrPedidosML.DesenhaIcone(const R: TRect; danfe: Boolean);
var
  x, y, idx: Integer;
begin
  // indice 0 = icone NF-e, indice 1 = codigo de barras (ImageListGrid)
  if danfe then
    idx := 0
  else
    idx := 1;
  x := R.Left + (R.Right - R.Left - ImageListGrid.Width) div 2;
  y := R.Top + (R.Bottom - R.Top - ImageListGrid.Height) div 2;
  if Assigned(ImageListGrid) and (ImageListGrid.Count > idx) then
    ImageListGrid.Draw(dgPedidos.Canvas, x, y, idx);
end;

procedure TFrPedidosML.dgPedidosDblClick(Sender: TObject);
var
  numdoc: string;
  col: TColumn;
  c: TGridCoord;
  pt: TPoint;
  idx: Integer;
begin
  // duplo clique no titulo da coluna ordena a grid por ela
  pt := dgPedidos.ScreenToClient(Mouse.CursorPos);
  c := dgPedidos.MouseCoord(pt.X, pt.Y);
  if c.Y = 0 then
  begin
    idx := c.X;
    if dgIndicator in dgPedidos.Options then
      Dec(idx);
    if (idx >= 0) and (idx < dgPedidos.Columns.Count) then
      OrdenaPorColuna(dgPedidos.Columns[idx].FieldName);
    Exit;
  end;

  if qPedidos.IsEmpty then
    Exit;
  // duplo clique nos icones nao abre o pedido
  col := ColunaEm(dgPedidos.ScreenToClient(Mouse.CursorPos).X, dgPedidos.ScreenToClient(Mouse.CursorPos).Y);
  if (col <> nil) and ((col.FieldName = 'tem_danfe') or (col.FieldName = 'tem_etiq')) then
    Exit;
  numdoc := qPedidosnumdoc.AsString;

  // abre a tela de pedidos pelo mesmo caminho do menu Pedidos - Vendas
  FRPRI.Vendas3Click(Self);
  if not Assigned(Fr_vendas_industria2) then
    Exit;

  // posiciona o pedido como faz o Localizar (fr_pedido)
  Fr_vendas_industria2.ativa_vendas1(numdoc);
  Fr_vendas_industria2.ativa_vendas2(numdoc);
  Fr_vendas_industria2.mostra_campos_vendas1('Pr');
  Fr_vendas_industria2.ativa_cr1(numdoc);
  Fr_vendas_industria2.DadosCCe;
end;

function TFrPedidosML.ColunaEm(X, Y: Integer): TColumn;
var
  c: TGridCoord;
  idx: Integer;
begin
  Result := nil;
  c := dgPedidos.MouseCoord(X, Y);
  if (c.X < 0) or (c.Y < 1) then
    Exit;
  idx := c.X;
  if dgIndicator in dgPedidos.Options then
    Dec(idx);
  if (idx >= 0) and (idx < dgPedidos.Columns.Count) then
    Result := dgPedidos.Columns[idx];
end;

procedure TFrPedidosML.dgPedidosMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  col: TColumn;
begin
  if Button <> mbLeft then
    Exit;
  // a coluna vem da posicao do mouse, porque com dgRowSelect a coluna atual nao muda
  col := ColunaEm(X, Y);
  dgPedidosCellClick(col);
end;

procedure TFrPedidosML.dgPedidosCellClick(Column: TColumn);
begin
  if qPedidos.IsEmpty or (Column = nil) then
    Exit;
  try
    if (Column.FieldName = 'tem_danfe') and (StrToIntDef(qPedidostem_danfe.AsString, 0) > 0) then
      ImprimirDanfe(qPedidosnumdoc.AsInteger)
    else if (Column.FieldName = 'tem_etiq') and (StrToIntDef(qPedidostem_etiq.AsString, 0) > 0) then
      ImprimirEtiqueta(qPedidosnumdoc.AsInteger);
  except
    on E: Exception do
      ShowMessage('Erro ao abrir o PDF: ' + E.Message);
  end;
end;

function UltimoPDFNaPasta(const pasta: string; desde: TDateTime): string;
var
  sr: TSearchRec;
  melhor: TDateTime;
begin
  Result := '';
  melhor := desde;
  if FindFirst(pasta + '*.pdf', faAnyFile, sr) = 0 then
  try
    repeat
      if (sr.Attr and faDirectory) = 0 then
        if FileDateToDateTime(sr.Time) >= melhor then
        begin
          melhor := FileDateToDateTime(sr.Time);
          Result := pasta + sr.Name;
        end;
    until FindNext(sr) <> 0;
  finally
    FindClose(sr);
  end;
end;

procedure TFrPedidosML.ImprimirDanfe(numdoc: Integer);
var
  q: TFDQuery;
  chave, arquivoNFe, pathSaida, arquivoPDF: string;
  inicio: TDateTime;
begin
  pathSaida := ExtractFilePath(Application.ExeName) + 'nf\';
  ForceDirectories(pathSaida);

  q := TFDQuery.Create(nil);
  try
    q.Connection := dao.CN;
    q.SQL.Text := 'SELECT a.xml, a.chave_nfe FROM vendas1 a WHERE a.numdoc = :numdoc';
    q.ParamByName('numdoc').AsInteger := numdoc;
    q.Open;

    chave := Trim(q.FieldByName('chave_nfe').AsString);
    if (chave = '') or q.FieldByName('xml').IsNull then
    begin
      ShowMessage('NF-e n'#227'o emitida para este pedido.');
      Exit;
    end;

    arquivoNFe := chave + '-procNFe.xml';
    TBlobField(q.FieldByName('xml')).SaveToFile(pathSaida + arquivoNFe);
  finally
    q.Free;
  end;

  dm.ACBrNFe1.NotasFiscais.Clear;
  dm.ACBrNFe1.NotasFiscais.LoadFromFile(pathSaida + arquivoNFe);
  dm.ACBrNFeDANFEFR1.fastfile := ExtractFilePath(Application.ExeName) + 'Relatorios\Danfe.fr3';
  dm.ACBrNFe1.DANFE.PathPDF := pathSaida;
  inicio := Now - 2 / 86400;
  dm.ACBrNFe1.DANFE.ImprimirDANFEPDF();

  DeleteFile(pathSaida + arquivoNFe);

  // o ACBr pode nomear o PDF de outro jeito; procura o chave.pdf ou o PDF mais recente da pasta
  arquivoPDF := pathSaida + chave + '.pdf';
  if not FileExists(arquivoPDF) then
    arquivoPDF := UltimoPDFNaPasta(pathSaida, inicio);
  if (arquivoPDF <> '') and FileExists(arquivoPDF) then
    ShellExecute(Handle, 'open', PChar(arquivoPDF), nil, nil, SW_SHOWNORMAL)
  else
    ShowMessage('O PDF da DANFE n'#227'o foi gerado.');
end;

procedure TFrPedidosML.ImprimirEtiqueta(numdoc: Integer);
var
  q: TFDQuery;
  pathSaida, arquivoPDF: string;
  fs: TStream;
begin
  q := TFDQuery.Create(nil);
  try
    q.Connection := dao.CN;
    q.SQL.Text := 'select etiqueta from ml_nfe_envio where numdoc = :numdoc and etiqueta is not null order by id desc limit 1';
    q.ParamByName('numdoc').AsInteger := numdoc;
    q.Open;
    if q.IsEmpty then
    begin
      ShowMessage('Etiqueta n'#227'o encontrada para este pedido.');
      Exit;
    end;

    pathSaida := ExtractFilePath(Application.ExeName) + 'etiquetas\';
    ForceDirectories(pathSaida);
    arquivoPDF := pathSaida + 'etiqueta_' + IntToStr(numdoc) + '.pdf';

    fs := q.CreateBlobStream(q.FieldByName('etiqueta'), bmRead);
    try
      with TFileStream.Create(arquivoPDF, fmCreate) do
      try
        CopyFrom(fs, 0);
      finally
        Free;
      end;
    finally
      fs.Free;
    end;
  finally
    q.Free;
  end;

  ShellExecute(Handle, 'open', PChar(arquivoPDF), nil, nil, SW_SHOWNORMAL);
end;

procedure TFrPedidosML.FormShow(Sender: TObject);
begin
  if edtComprador = nil then
    CriaFiltroComprador;
  if cbStatus.Items.Count = 0 then
  begin
    cbStatus.Items.Add('TODOS');
    cbStatus.Items.Add(#192 + ' FATURAR');
    cbStatus.Items.Add('FATURADO');
    cbStatus.Items.Add('CANCELADO');
    cbStatus.ItemIndex := 0;
    dtFinal.Date := Date;
    dtInicial.Date := Date - 30;
  end;
  CarregaPedidos;
end;

procedure TFrPedidosML.btAtualizarClick(Sender: TObject);
begin
  CarregaPedidos;
end;

procedure TFrPedidosML.ImprimirPedidos(PDF: Boolean);
var
  Titulo: string;
  memoPeriodo: TObject;
begin
  if qPedidos.IsEmpty then
  begin
    ShowMessage('N'#227'o h'#225' pedidos para imprimir.');
    Exit;
  end;

  if not(fR_RELATORIO.LoadFromFile(ExtractFilePath(Application.ExeName) +
    'Relatorios\un_pedidos_ml.fr3')) then
  begin
    dao.msg('Relat'#243'rio n'#227'o encontrado nas configura'#231#245'es do Sistema' + #13 +
      'Avise o Suporte');
    Exit;
  end;

  Titulo := 'Per'#237'odo: ' + FormatDateTime('dd/mm/yyyy', dtInicial.Date) + ' a ' +
    FormatDateTime('dd/mm/yyyy', dtFinal.Date) + '   |   Status: ' + cbStatus.Text;
  memoPeriodo := fR_RELATORIO.FindObject('mPeriodo');
  if memoPeriodo is TfrxMemoView then
    TfrxMemoView(memoPeriodo).Text := Titulo;

  qPedidos.First;

  if PDF then
  begin
    fR_RELATORIO.PrepareReport(True);
    frxPDFExport1.ShowDialog := False;
    frxPDFExport1.FileName := 'PedidosML_' + FormatDateTime('yyyymmdd_hhnnss', Now) + '.pdf';
    fR_RELATORIO.Export(frxPDFExport1);
  end
  else
    fR_RELATORIO.ShowReport;
end;

procedure TFrPedidosML.btImprimirClick(Sender: TObject);
begin
  ImprimirPedidos(False);
end;

end.
