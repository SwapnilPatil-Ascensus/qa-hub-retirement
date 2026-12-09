Set shell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")
hubRoot = fso.GetParentFolderName(WScript.ScriptFullName)
uriArg = "qahub://start"
If WScript.Arguments.Count > 0 Then
  uriArg = WScript.Arguments(0)
End If
psScript = hubRoot & "\Launch-QaHub.ps1"
cmd = "powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & psScript & """ -Uri """ & uriArg & """"
shell.Run cmd, 0, False
