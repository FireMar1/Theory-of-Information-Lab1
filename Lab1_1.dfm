object Form1: TForm1
  Left = 0
  Top = 0
  BorderIcons = [biSystemMenu]
  Caption = 'CypherLab'
  ClientHeight = 461
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -20
  Font.Name = 'Segoe UI'
  Font.Style = []
  Menu = MainMenu1
  Position = poScreenCenter
  TextHeight = 28
  object InputLabel: TLabel
    Left = 232
    Top = 8
    Width = 153
    Height = 28
    Caption = #1042#1093#1086#1076#1085#1072#1103' '#1089#1090#1088#1086#1082#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object OutputLabel: TLabel
    Left = 230
    Top = 104
    Width = 155
    Height = 28
    Caption = #1042#1099#1093#1086#1076#1085#1072#1103' '#1089#1090#1088#1086#1082#1072
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -20
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentFont = False
  end
  object KeyLabel: TLabel
    Left = 232
    Top = 200
    Width = 153
    Height = 28
    Caption = #1050#1083#1102#1095#1077#1074#1086#1077' '#1089#1083#1086#1074#1086
  end
  object OutputStringLabel: TLabel
    Left = 8
    Top = 152
    Width = 608
    Height = 28
    AutoSize = False
  end
  object RadioGroupLanguage: TRadioGroup
    Left = 8
    Top = 348
    Width = 185
    Height = 105
    Caption = #1071#1079#1099#1082
    Items.Strings = (
      #1040#1085#1075#1083#1080#1081#1089#1082#1080#1081
      #1056#1091#1089#1089#1082#1080#1081)
    TabOrder = 0
  end
  object RadioGroupCypher: TRadioGroup
    Left = 216
    Top = 348
    Width = 193
    Height = 105
    Caption = #1064#1080#1092#1088
    Items.Strings = (
      #1057#1090#1086#1083#1073#1094#1086#1074#1099#1081' '#1096#1080#1092#1088
      #1064#1080#1092#1088' '#1042#1080#1078#1077#1085#1077#1088#1072)
    TabOrder = 1
  end
  object RadioGroupAction: TRadioGroup
    Left = 431
    Top = 348
    Width = 185
    Height = 105
    Caption = #1044#1077#1081#1089#1090#1074#1080#1077
    Items.Strings = (
      #1047#1072#1096#1080#1092#1088#1086#1074#1072#1090#1100
      #1044#1077#1096#1080#1092#1088#1086#1074#1072#1090#1100)
    TabOrder = 2
  end
  object InputStringEdit: TEdit
    Left = 8
    Top = 56
    Width = 608
    Height = 36
    TabOrder = 3
    TextHint = #1042#1074#1077#1076#1080#1090#1077' '#1090#1077#1082#1089#1090' 1-55 '#1089#1080#1084#1074#1086#1083#1086#1074
  end
  object KeyStringEdit: TEdit
    Left = 8
    Top = 248
    Width = 608
    Height = 36
    TabOrder = 4
    TextHint = #1042#1074#1077#1076#1080#1090#1077' '#1082#1083#1102#1095#1077#1074#1086#1077' '#1089#1083#1086#1074#1086' 1-55 '#1089#1080#1084#1074#1086#1083#1086#1074
  end
  object ResultButton: TButton
    Left = 232
    Top = 303
    Width = 153
    Height = 39
    Caption = #1042#1099#1087#1086#1083#1085#1080#1090#1100
    TabOrder = 5
    OnClick = ResultButtonClick
  end
  object MainMenu1: TMainMenu
    Left = 600
    object FileButton: TMenuItem
      Caption = #1060#1072#1081#1083
      object OpenButton: TMenuItem
        Caption = #1054#1090#1082#1088#1099#1090#1100
        OnClick = OpenButtonClick
      end
      object CloseButton: TMenuItem
        Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100
        OnClick = CloseButtonClick
      end
      object ExitButton: TMenuItem
        Caption = #1042#1099#1093#1086#1076
        OnClick = ExitButtonClick
      end
    end
    object InstructionButton: TMenuItem
      Caption = #1048#1085#1089#1090#1088#1091#1082#1094#1080#1103
      OnClick = InstructionButtonClick
    end
    object AboutDevButton: TMenuItem
      Caption = #1054' '#1088#1072#1079#1088#1072#1073#1086#1090#1095#1080#1082#1077
      OnClick = AboutDevButtonClick
    end
  end
  object OpenTextFileDialog1: TOpenTextFileDialog
    Left = 552
    Top = 8
  end
  object SaveTextFileDialog1: TSaveTextFileDialog
    Left = 512
    Top = 8
  end
end
