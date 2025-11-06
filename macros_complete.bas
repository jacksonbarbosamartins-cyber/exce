Attribute VB_Name = "IVA_Macros"
Sub LimparInputs()
    Sheets("Input").Range("B4:B8").ClearContents
    MsgBox "Inputs limpos.", vbInformation, "Pronto"
End Sub

Sub GerarRelatorioPDF()
    Dim ws As Worksheet
    Set ws = ThisWorkbook.Sheets("Dashboard")
    Dim fname As String
    fname = ThisWorkbook.Path & Application.PathSeparator & "Relatorio_Tributos_" & Format(Now, "yyyymmdd_HHMMSS") & ".pdf"
    ws.ExportAsFixedFormat Type:=xlTypePDF, Filename:=fname, Quality:=xlQualityStandard
    MsgBox "Relatório PDF salvo em:" & vbCrLf & fname, vbInformation, "Exportado"
End Sub

Sub AtualizarResumo()
    ' For users who prefer a manual refresh (if needed)
    ThisWorkbook.RefreshAll
    MsgBox "Atualizações concluídas.", vbInformation, "Atualizado"
End Sub

Sub ExportarLancamentosCSV()
    Dim ws As Worksheet
    Set ws = ThisWorkbook.Sheets("Lancamentos")
    Dim fname As String
    fname = ThisWorkbook.Path & Application.PathSeparator & "Lancamentos_Export_" & Format(Now, "yyyymmdd_HHMMSS") & ".csv"
    Open fname For Output As #1
    Dim r As Long, c As Long, lastRow As Long, lastCol As Long, line As String
    lastRow = ws.Cells(ws.Rows.Count, "A").End(xlUp).Row
    lastCol = 9 ' A:I
    For r = 1 To lastRow
        line = ""
        For c = 1 To lastCol
            line = line & """" & Replace(CStr(ws.Cells(r, c).Value), """", """""") & """"
            If c < lastCol Then line = line & ","
        Next c
        Print #1, line
    Next r
    Close #1
    MsgBox "Lançamentos exportados para: " & fname, vbInformation, "Exportado"
End Sub
