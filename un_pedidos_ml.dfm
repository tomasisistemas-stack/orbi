object FrPedidosML: TFrPedidosML
  Left = 0
  Top = 0
  Caption = 'Pedidos Mercado Livre'
  ClientHeight = 600
  ClientWidth = 900
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TsPanel
    Left = 0
    Top = 559
    Width = 900
    Height = 41
    Align = alBottom
    BevelInner = bvLowered
    TabOrder = 0
    SkinData.SkinSection = 'PANEL'
    object btImprimir: TsSpeedButton
      Left = 8
      Top = 6
      Width = 86
      Height = 30
      Caption = 'Imprimir'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btImprimirClick
      SkinData.SkinSection = 'SPEEDBUTTON'
    end
  end
  object Panel2: TsPanel
    Left = 0
    Top = 0
    Width = 900
    Height = 41
    Align = alTop
    BevelInner = bvLowered
    TabOrder = 1
    SkinData.SkinSection = 'PANEL'
    object btAtualizar: TsSpeedButton
      Left = 8
      Top = 6
      Width = 86
      Height = 30
      Caption = 'Atualizar'
      Flat = True
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      OnClick = btAtualizarClick
      SkinData.SkinSection = 'SPEEDBUTTON'
    end
    object lbTotal: TsLabel
      Left = 104
      Top = 14
      Width = 56
      Height = 13
      Caption = 'Registros: 0'
      ParentFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
    end
    object lbPeriodo: TsLabel
      Left = 180
      Top = 14
      Width = 50
      Height = 13
      Caption = 'Per'#237'odo:'
      ParentFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
    end
    object lbAte: TsLabel
      Left = 340
      Top = 14
      Width = 19
      Height = 13
      Caption = 'at'#233
      ParentFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
    end
    object lbStatus: TsLabel
      Left = 478
      Top = 14
      Width = 41
      Height = 13
      Caption = 'Status:'
      ParentFont = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
    end
    object dtInicial: TDateTimePicker
      Left = 228
      Top = 10
      Width = 104
      Height = 21
      Date = 46322.441102291670000000
      Format = 'dd/MM/yyyy'
      Time = 46322.441102291670000000
      TabOrder = 0
    end
    object dtFinal: TDateTimePicker
      Left = 364
      Top = 10
      Width = 104
      Height = 21
      Date = 46322.441102314820000000
      Format = 'dd/MM/yyyy'
      Time = 46322.441102314820000000
      TabOrder = 2
    end
    object cbStatus: TComboBox
      Left = 524
      Top = 10
      Width = 130
      Height = 21
      Style = csDropDownList
      TabOrder = 1
    end
  end
  object dgPedidos: TDBGrid
    Left = 0
    Top = 41
    Width = 900
    Height = 518
    Align = alClient
    Color = clWhite
    DataSource = dsPedidos
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgCancelOnExit]
    ReadOnly = True
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = []
    OnDrawColumnCell = dgPedidosDrawColumnCell
    OnDblClick = dgPedidosDblClick
    OnMouseUp = dgPedidosMouseUp
  end
  object dsPedidos: TDataSource
    DataSet = qPedidos
    Left = 48
    Top = 120
  end
  object qPedidos: TFDQuery
    Connection = dao.CN
    SQL.Strings = (
      'select '
      '  q.numdoc,'
      '  q.buyer_name,'
      '  q.total_amount,'
      '  q.taxa_ml,'
      '  q.taxa_frete,'
      '  q.data_fechamento,'
      '  q.status,'
      '  q.tem_danfe,'
      '  q.tem_etiq, '
      '  q.tot_liquido,'
      '  q.custo,'
      '  cast(case when q.custo > 0 '
      
        '       then (((q.tot_liquido - q.taxa_frete - q.taxa_ml - q.cust' +
        'o) / (q.custo + q.taxa_frete + q.taxa_ml)) * 100) '
      '  else 0'
      '  end as numeric(15,2)) margem'
      'from'
      '('
      '   select '
      '     m.numdoc, '
      '     cast(upper(m.buyer_name) as varchar(200)) buyer_name, '
      '     m.total_amount,'
      '     m.taxa_ml, '
      '     m.taxa_frete, '
      '     m.data_fechamento,'
      
        '     cast(case when v.chave_nfe is not null then 1 else 0 end as' +
        ' varchar(50)) tem_danfe, '
      
        '     (select cast(count(*) as varchar(50)) from ml_nfe_envio e w' +
        'here e.numdoc = m.numdoc and e.etiqueta is not null) tem_etiq, '
      '     cast(case v.faturado when 0 then '#39'FATURAR'#39' '
      '                          when 1 then '#39'FATURADO'#39
      '                          when 2 then '#39'CANCELADO'#39' '
      '          end as varchar(100)) status,'
      '     v.tot_liquido,'
      '     (select sum(p.custo * vc.qtd) '
      '      from vendas2 vc '
      '      inner join produto p on p.cod_produto = vc.cod_produto'
      '      where vc.numdoc = v.NUMDOC) custo'
      ''
      'from ml_pedido m'
      'inner join vendas1 v on v.numdoc = m.numdoc'
      ') q'
      'order by 2 desc'
      '')
    Left = 120
    Top = 120
    object qPedidosnumdoc: TIntegerField
      Alignment = taCenter
      DisplayLabel = 'N'#186' Pedido'
      FieldName = 'numdoc'
      Origin = 'numdoc'
    end
    object qPedidosdata_fechamento: TSQLTimeStampField
      Alignment = taCenter
      DisplayLabel = 'Data Compra'
      DisplayWidth = 20
      FieldName = 'data_fechamento'
      Origin = 'data_fechamento'
    end
    object qPedidosbuyer_name: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Comprador'
      DisplayWidth = 50
      FieldName = 'buyer_name'
      Origin = 'buyer_name'
      ReadOnly = True
      Size = 100
    end
    object qPedidosstatus: TStringField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Status'
      DisplayWidth = 15
      FieldName = 'status'
      Origin = 'status'
      ReadOnly = True
      Size = 100
    end
    object qPedidostotal_amount: TBCDField
      DisplayLabel = 'Valor ML'
      FieldName = 'total_amount'
      Origin = 'total_amount'
      currency = True
      Precision = 15
      Size = 2
    end
    object qPedidostot_liquido: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Vlr. Pedido'
      FieldName = 'tot_liquido'
      Origin = 'tot_liquido'
      currency = True
      Precision = 15
    end
    object qPedidostaxa_frete: TBCDField
      DisplayLabel = 'Taxa Frete'
      DisplayWidth = 10
      FieldName = 'taxa_frete'
      Origin = 'taxa_frete'
      currency = True
      Precision = 15
      Size = 2
    end
    object qPedidostaxa_ml: TBCDField
      DisplayLabel = 'Taxa ML'
      DisplayWidth = 10
      FieldName = 'taxa_ml'
      Origin = 'taxa_ml'
      currency = True
      Precision = 15
      Size = 2
    end
    object qPedidoscusto: TFMTBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'Custo Ped.'
      DisplayWidth = 16
      FieldName = 'custo'
      Origin = 'custo'
      ReadOnly = True
      currency = True
      Precision = 64
      Size = 0
    end
    object qPedidosmargem: TBCDField
      AutoGenerateValue = arDefault
      DisplayLabel = 'M.Luc.(%)'
      DisplayWidth = 10
      FieldName = 'margem'
      ProviderFlags = []
      DisplayFormat = '##0.00'
      Precision = 15
      Size = 2
    end
    object qPedidostem_danfe: TStringField
      Alignment = taCenter
      DisplayLabel = 'NF-e'
      DisplayWidth = 8
      FieldName = 'tem_danfe'
      Size = 50
    end
    object qPedidostem_etiq: TStringField
      Alignment = taCenter
      DisplayLabel = 'Etiqueta'
      DisplayWidth = 8
      FieldName = 'tem_etiq'
      Size = 50
    end
  end
  object fR_RELATORIO: TfrxReport
    Tag = 1
    Version = '6.9.3'
    DotMatrixReport = False
    IniFile = '\Software\Fast Reports'
    PreviewOptions.Buttons = [pbPrint, pbLoad, pbSave, pbExport, pbZoom, pbFind, pbOutline, pbPageSetup, pbTools, pbEdit, pbNavigator, pbExportQuick, pbCopy, pbSelection]
    PreviewOptions.Zoom = 1.000000000000000000
    PrintOptions.Printer = 'Padr'#227'o'
    PrintOptions.PrintOnSheet = 0
    ReportOptions.CreateDate = 46322.474736805600000000
    ReportOptions.LastChange = 46357.309169594900000000
    ScriptLanguage = 'PascalScript'
    ScriptText.Strings = (
      'var ZebraFlag: Integer;'
      ''
      'procedure ZebraBandOnBeforePrint(Sender: TfrxComponent);'
      'begin'
      '  if Sender is TfrxBand then'
      '  begin'
      '    ZebraFlag := ZebraFlag + 1;'
      '    with TfrxMasterData(Sender) do'
      '    begin'
      '      if (ZebraFlag mod 2) = 0 then'
      '        TfrxBrushFill(Fill).BackColor := $00E0E0E0'
      '      else'
      '        TfrxBrushFill(Fill).BackColor := clwhite;'
      '    end;'
      '  end;'
      'end;'
      ''
      'procedure ReportOnStartReport(Sender: TfrxComponent);'
      'begin'
      '  ZebraFlag := 0;'
      'end;'
      ''
      'begin'
      ''
      'end.')
    OnReportPrint = 'frxReportOnReportPrint'
    Left = 320
    Top = 120
    Datasets = <
      item
        DataSet = frxDBDataset1
        DataSetName = 'Pedidos'
      end>
    Variables = <>
    Style = <>
    object Data: TfrxDataPage
      Height = 1000.000000000000000000
      Width = 1000.000000000000000000
    end
    object Page1: TfrxReportPage
      Orientation = poLandscape
      PaperWidth = 297.000000000000000000
      PaperHeight = 210.000000000000000000
      PaperSize = 9
      LeftMargin = 10.000000000000000000
      RightMargin = 10.000000000000000000
      TopMargin = 10.000000000000000000
      BottomMargin = 10.000000000000000000
      Frame.Typ = []
      MirrorMode = []
      object ReportTitle1: TfrxReportTitle
        FillType = ftBrush
        Frame.Typ = []
        Height = 44.000000000000000000
        Top = 18.897650000000000000
        Width = 1046.929810000000000000
        StartNewPage = True
        object mTitulo: TfrxMemoView
          AllowVectorExport = True
          Width = 1047.000000000000000000
          Height = 20.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -16
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = []
          Memo.UTF8W = (
            'Pedidos Mercado Livre')
          ParentFont = False
        end
        object mPeriodo: TfrxMemoView
          AllowVectorExport = True
          Top = 22.000000000000000000
          Width = 1047.000000000000000000
          Height = 18.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          ParentFont = False
        end
      end
      object PageHeader1: TfrxPageHeader
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.000000000000000000
        Top = 86.929190000000000000
        Width = 1046.929810000000000000
        object hNum: TfrxMemoView
          AllowVectorExport = True
          Top = 2.000000000000000000
          Width = 47.244094490000000000
          Height = 18.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'N'#186' Ped.')
          ParentFont = False
        end
        object hData: TfrxMemoView
          AllowVectorExport = True
          Left = 47.000000000000000000
          Top = 2.000000000000000000
          Width = 105.826771650000000000
          Height = 18.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'Fechamento')
          ParentFont = False
        end
        object hComprador: TfrxMemoView
          AllowVectorExport = True
          Left = 153.000000000000000000
          Top = 2.000000000000000000
          Width = 377.952755910000000000
          Height = 18.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'Comprador')
          ParentFont = False
        end
        object hValor: TfrxMemoView
          AllowVectorExport = True
          Left = 530.645640000000000000
          Top = 1.779530000000000000
          Width = 75.590551180000000000
          Height = 18.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Valor')
          ParentFont = False
        end
        object hTaxaMl: TfrxMemoView
          AllowVectorExport = True
          Left = 606.188930000000000000
          Top = 2.000000000000000000
          Width = 62.204700000000000000
          Height = 18.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Taxa ML')
          ParentFont = False
        end
        object hTaxaFrete: TfrxMemoView
          AllowVectorExport = True
          Left = 668.393630000000000000
          Top = 2.000000000000000000
          Width = 65.984230000000000000
          Height = 18.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Taxa Frete')
          ParentFont = False
        end
        object hStatus: TfrxMemoView
          AllowVectorExport = True
          Left = 880.000000000000000000
          Top = 2.000000000000000000
          Width = 160.000000000000000000
          Height = 18.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          Memo.UTF8W = (
            'Status')
          ParentFont = False
        end
        object Memo1: TfrxMemoView
          AllowVectorExport = True
          Left = 808.039890000000000000
          Top = 2.000000000000000000
          Width = 71.811023620000000000
          Height = 18.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haCenter
          Memo.UTF8W = (
            '% Marg.L.')
          ParentFont = False
          UseDefaultCharset = True
        end
        object Memo3: TfrxMemoView
          AllowVectorExport = True
          Left = 733.228820000000000000
          Top = 1.779530000000000000
          Width = 75.590551180000000000
          Height = 18.000000000000000000
          DataSet = frxDBDataset1
          DataSetName = 'Pedidos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftBottom]
          HAlign = haRight
          Memo.UTF8W = (
            'Custo')
          ParentFont = False
        end
      end
      object MasterData1: TfrxMasterData
        FillType = ftBrush
        Frame.Typ = []
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -7
        Font.Name = 'Arial'
        Font.Style = []
        Height = 18.000000000000000000
        ParentFont = False
        Top = 170.078850000000000000
        Width = 1046.929810000000000000
        DataSet = frxDBDataset1
        DataSetName = 'Pedidos'
        RowCount = 0
        object dNum: TfrxMemoView
          AllowVectorExport = True
          Width = 47.244094490000000000
          Height = 18.000000000000000000
          DataField = 'numdoc'
          DataSet = frxDBDataset1
          DataSetName = 'Pedidos'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[Pedidos."numdoc"]')
          ParentFont = False
        end
        object dData: TfrxMemoView
          AllowVectorExport = True
          Left = 47.000000000000000000
          Width = 105.826771653543300000
          Height = 18.000000000000000000
          DisplayFormat.FormatStr = 'dd/mm/yyyy hh:nn'
          DisplayFormat.Kind = fkDateTime
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[Pedidos."DATA_FECHAMENTO"]')
          ParentFont = False
        end
        object dComprador: TfrxMemoView
          AllowVectorExport = True
          Left = 153.000000000000000000
          Width = 377.952755905511800000
          Height = 18.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -13
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[Pedidos."BUYER_NAME"]')
          ParentFont = False
        end
        object dValor: TfrxMemoView
          AllowVectorExport = True
          Left = 530.645640000000000000
          Width = 75.590551180000000000
          Height = 18.000000000000000000
          DisplayFormat.FormatStr = '#,##0.00'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[Pedidos."TOTAL_AMOUNT"]')
          ParentFont = False
        end
        object dTaxaMl: TfrxMemoView
          AllowVectorExport = True
          Left = 606.188930000000000000
          Width = 62.204700000000000000
          Height = 18.000000000000000000
          DisplayFormat.FormatStr = '#,##0.00'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[Pedidos."TAXA_ML"]')
          ParentFont = False
        end
        object dTaxaFrete: TfrxMemoView
          AllowVectorExport = True
          Left = 668.393630000000000000
          Width = 65.984230000000000000
          Height = 18.000000000000000000
          DisplayFormat.FormatStr = '#,##0.00'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[Pedidos."TAXA_FRETE"]')
          ParentFont = False
        end
        object dStatus: TfrxMemoView
          AllowVectorExport = True
          Left = 880.000000000000000000
          Width = 160.000000000000000000
          Height = 18.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[Pedidos."STATUS"]')
          ParentFont = False
        end
        object Memo2: TfrxMemoView
          AllowVectorExport = True
          Left = 808.039890000000000000
          Width = 71.811023620000000000
          Height = 18.000000000000000000
          DataField = 'margem'
          DataSet = frxDBDataset1
          DataSetName = 'Pedidos'
          DisplayFormat.FormatStr = '#,##0.00'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haCenter
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[Pedidos."margem"]')
          ParentFont = False
        end
        object Memo4: TfrxMemoView
          AllowVectorExport = True
          Left = 733.228820000000000000
          Width = 75.590551180000000000
          Height = 18.000000000000000000
          DataField = 'custo'
          DataSet = frxDBDataset1
          DataSetName = 'Pedidos'
          DisplayFormat.FormatStr = '#,##0.00'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[Pedidos."custo"]')
          ParentFont = False
        end
      end
      object PageFooter1: TfrxPageFooter
        FillType = ftBrush
        Frame.Typ = []
        Height = 20.000000000000000000
        Top = 294.803340000000000000
        Width = 1046.929810000000000000
        object mRodape: TfrxMemoView
          AllowVectorExport = True
          Left = 760.000000000000000000
          Top = 2.000000000000000000
          Width = 287.000000000000000000
          Height = 18.000000000000000000
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = []
          Frame.Typ = []
          HAlign = haRight
          Memo.UTF8W = (
            'P'#225'gina [Page#] de [TotalPages#]')
          ParentFont = False
        end
      end
      object ReportSummary1: TfrxReportSummary
        FillType = ftBrush
        Frame.Typ = []
        Height = 22.677180000000000000
        Top = 249.448980000000000000
        Width = 1046.929810000000000000
        object Memo5: TfrxMemoView
          AllowVectorExport = True
          Left = 529.134200000000000000
          Width = 75.590551180000000000
          Height = 18.000000000000000000
          DisplayFormat.FormatStr = '#,##0.00'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[SUM(<Pedidos."total_amount">,MasterData1)]')
          ParentFont = False
        end
        object Memo6: TfrxMemoView
          AllowVectorExport = True
          Left = 604.677490000000000000
          Width = 62.204700000000000000
          Height = 18.000000000000000000
          DisplayFormat.FormatStr = '#,##0.00'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[SUM(<Pedidos."taxa_ml">,MasterData1)]'
            '')
          ParentFont = False
        end
        object Memo7: TfrxMemoView
          AllowVectorExport = True
          Left = 666.882190000000000000
          Width = 65.984230000000000000
          Height = 18.000000000000000000
          DisplayFormat.FormatStr = '#,##0.00'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[SUM(<Pedidos."taxa_frete">,MasterData1)]')
          ParentFont = False
        end
        object Memo8: TfrxMemoView
          AllowVectorExport = True
          Left = 806.528450000000000000
          Width = 71.811023620000000000
          Height = 18.000000000000000000
          DataSet = frxDBDataset1
          DataSetName = 'Pedidos'
          DisplayFormat.FormatStr = '#,##0.00'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haCenter
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            
              '[(((SUM(<Pedidos."total_amount">) - (SUM(<Pedidos."custo">)+SUM(' +
              '<Pedidos."taxa_frete">)+SUM(<Pedidos."taxa_ml">)))/(SUM(<Pedidos' +
              '."custo">)+SUM(<Pedidos."taxa_frete">)+SUM(<Pedidos."taxa_ml">))' +
              '))*100]')
          ParentFont = False
        end
        object Memo9: TfrxMemoView
          AllowVectorExport = True
          Left = 731.717380000000000000
          Width = 75.590551180000000000
          Height = 18.000000000000000000
          DataSet = frxDBDataset1
          DataSetName = 'Pedidos'
          DisplayFormat.FormatStr = '#,##0.00'
          DisplayFormat.Kind = fkNumeric
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -12
          Font.Name = 'Arial'
          Font.Style = [fsBold]
          Frame.Typ = [ftTop]
          HAlign = haRight
          Highlight.ApplyFont = False
          Highlight.Font.Charset = DEFAULT_CHARSET
          Highlight.Font.Color = clRed
          Highlight.Font.Height = -13
          Highlight.Font.Name = 'Arial'
          Highlight.Font.Style = []
          Highlight.Condition = '<Line#> mod 2 = 0'
          Highlight.FillType = ftBrush
          Highlight.Fill.BackColor = 15724527
          Highlight.Frame.Typ = []
          Memo.UTF8W = (
            '[SUM(<Pedidos."custo">,MasterData1)]')
          ParentFont = False
        end
      end
    end
  end
  object frxPDFExport1: TfrxPDFExport
    ShowDialog = False
    UseFileCache = True
    ShowProgress = True
    OverwritePrompt = False
    DataOnly = False
    InteractiveFormsFontSubset = 'A-Z,a-z,0-9,#43-#47 '
    OpenAfterExport = False
    PrintOptimized = False
    Outline = False
    Background = False
    HTMLTags = True
    Quality = 95
    Transparency = False
    Author = 'FastReport'
    Subject = 'FastReport PDF export'
    ProtectionFlags = [ePrint, eModify, eCopy, eAnnot]
    HideToolbar = False
    HideMenubar = False
    HideWindowUI = False
    FitWindow = False
    CenterWindow = False
    PrintScaling = False
    PdfA = False
    PDFStandard = psNone
    PDFVersion = pv17
    Left = 400
    Top = 120
  end
  object frxDBDataset1: TfrxDBDataset
    UserName = 'Pedidos'
    CloseDataSource = False
    FieldAliases.Strings = (
      'numdoc=numdoc'
      'data_fechamento=data_fechamento'
      'buyer_name=buyer_name'
      'total_amount=total_amount'
      'status=status'
      'taxa_ml=taxa_ml'
      'taxa_frete=taxa_frete'
      'tem_danfe=tem_danfe'
      'tem_etiq=tem_etiq'
      'margem=margem'
      'tot_liquido=tot_liquido'
      'custo=custo')
    DataSet = qPedidos
    BCDToCurrency = False
    Left = 240
    Top = 120
  end
  object ImageListGrid: TImageList
    Left = 440
    Top = 296
    Bitmap = {
      494C010102002C002C0010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      000000000000000000000000000000000000FFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000C0C0C000F0FBFF00000000000000
      000000000000000000000000000000000000000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000CCCC9900F0CAA600CC999900000000000000
      000000000000000000000000000000000000000000FF000000FF000000FF0000
      00FF8080800080808000C0C0C0008080800080808000C0C0C00080808000C0C0
      C000000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000F0FBFF00F0CAA600F0CAA600C0C0C0000000
      000000000000000000000000000000000000000000FF000000FF000000FF0000
      00FF808080008080800080808000808080008080800080808000808080008080
      8000000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000099CCCC0099CCCC00F0CAA600F0CAA600CC999900F0FB
      FF0000000000000000000000000000000000000000FF000000FF000000FF0000
      00FFC0C0C000C0C0C000000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F0FBFF0033996600A4A0A0007777770077777700F0CAA600F0CAA600CCCC
      9900CC999900F0FBFF000000000000000000C0C0C000C0C0C000C0C0C000C0C0
      C00080808000C0C0C000C0C0C000C0C0C00080808000C0C0C00080808000C0C0
      C00080808000C0C0C00080808000808080000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008686860099CCCC0000000000F0CAA600F0CAA60077777700CCCC9900F0CA
      A600F0CAA600CC99990000000000000000008080800080808000C0C0C0008080
      8000C0C0C00080808000C0C0C00080808000000000FFC0C0C000808080008000
      0000000000FF80000000C0C0C000808080000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00008686860099CCCC00F0CAA600CCCC9900C0C0C000CCCC990099996600CC99
      9900F0CAA600CCCC99000000000000000000C0C0C000C0C0C000C0C0C0000000
      00FF80808000000000FFC0C0C000000000FFC0C0C000000000FFC0C0C0000000
      00FFC0C0C00080808000C0C0C000C0C0C0000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000086868600CCCC9900F0CAA60000000000C0DCC00000000000C0C0C0007777
      7700F0CAA600CCCC9900F0FBFF0000000000000000FF000000FF000000FF0000
      00FF000000FF000000FFC0C0C000C0C0C000C0C0C000000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0DCC000CCCC9900C0C0
      C000CCCC990099996600F0CAA60000000000C0C0C000C0DCC000C0C0C000F0CA
      A60099993300F0CAA600CC99990000000000000000FF000000FF000000FF0000
      00FF808080008080800000808000008080000080800000808000808080000000
      00FF000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000F0FBFF00F0CAA600F0CAA600F0CA
      A600F0CAA60077777700F0CAA60000000000CCCC9900C0DCC000F0FBFF00F0CA
      A60099996600F0CAA600F0CAA600CCCC9900000000FF000000FF000000FF8080
      800000FFFF0000FFFF00C0C0C000C0C0C000C0C0C00000FFFF0000FFFF008080
      8000000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000CCCC9900C0DCC000CCCC
      9900CCCC9900F0CAA60033993300F0CAA6000000000000000000F0CAA600F0CA
      A600CCCC9900CC999900F0CAA600F0FBFF00000000FF000000FF000000FF00FF
      FF0000FFFF00C0C0C000C0C0C000000000FF000000FFC0C0C0008080800000FF
      FF00C0C0C000000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000C0DCC00000000000CCCC
      9900F0FBFF00C0DCC000F0CAA60033993300CC999900CCCC9900F0CAA600F0CA
      A600F0CAA600339999000000000000000000000000FF000000FF000000FFC0C0
      C000000000FF000000FFC0C0C000000000FF000000FF000000FF000000FFC0C0
      C000C0C0C000000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000CCCC9900C0DC
      C00000000000C0C0C000CCCC9900F0CAA600999966003366330099CC990099CC
      CC0033996600F0FBFF000000000000000000000000FF000000FF000000FFC0C0
      C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0C000C0C0
      C000000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000F0CAA600F0CAA600F0FBFF0000000000F0FBFF00C0DCC000C0DCC000C0DC
      C00000000000000000000000000000000000000000FF000000FF000000FF0000
      00FFC0C0C000C0C0C00000FFFF000080800000FFFF00C0C0C000C0C0C0000000
      00FF000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF000000FF000000FF000000FF0000
      00FF000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF000000FFFF00000000FF3FFFFF00000000
      FE3FF00F00000000FE1FF00F00000000FC0FF3FF00000000F003000000000000
      F203008800000000F003155000000000F141FC7F000000008101F01F00000000
      0100E00F0000000080C0E18700000000A003EDE700000000C803E00F00000000
      F10FF01F00000000FFFFFFFF0000000000000000000000000000000000000000
      000000000000}
  end
end
