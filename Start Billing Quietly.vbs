' Royal Billing - quiet launcher (Windows)
' Starts the Billing Server with its window MINIMISED to the taskbar, so the
' shop owner only sees the billing app, not a big black console window.
' The server opens the billing window by itself.
'
' Rule: if Royal Billing is already running, this just brings the billing
' window back up - no popup to answer. If it is not running, it starts fresh.
Option Explicit
Dim sh, fs, here, exe, logf, lockDir, wmi, procs, url, line, f, q

q = Chr(34) ' one double-quote character, used to build quoted command lines

Set sh = CreateObject("WScript.Shell")
Set fs = CreateObject("Scripting.FileSystemObject")
here = fs.GetParentFolderName(WScript.ScriptFullName)
exe = here & "\BillingServer-Windows.exe"
logf = here & "\server-log.txt"
lockDir = sh.ExpandEnvironmentStrings("%TEMP%") & "\RoyalBilling-launch.lock"

Sub Msg(t)
  MsgBox t, 16, "Royal Billing"
End Sub

If Not fs.FileExists(exe) Then
  Msg "BillingServer-Windows.exe was not found next to this file." & vbCrLf & _
      "Keep this file inside the Royal Billing folder."
  WScript.Quit 1
End If

' ---- ignore a second click while another launch is still starting up ----
' CreateFolder fails if the folder already exists, which makes this check
' atomic: two clicks at nearly the same instant cannot both "win" and start
' two copies of the server (two copies at once could overwrite each other's
' bills). A lock older than 60 seconds is treated as left over from a crash.
On Error Resume Next
Err.Clear
fs.CreateFolder lockDir
If Err.Number <> 0 Then
  Dim age : age = 999
  If fs.FolderExists(lockDir) Then age = DateDiff("s", fs.GetFolder(lockDir).DateLastModified, Now)
  If age > 60 Then
    fs.DeleteFolder lockDir, True
    Err.Clear
    fs.CreateFolder lockDir
  End If
  If Err.Number <> 0 Then WScript.Quit 0 ' another launch is already in progress
End If
On Error GoTo 0

' ---- already running? just bring the billing window back up, quietly ----
Set wmi = GetObject("winmgmts:\\.\root\cimv2")
Set procs = wmi.ExecQuery("SELECT ProcessId FROM Win32_Process WHERE Name = 'BillingServer-Windows.exe'")
If procs.Count > 0 Then
  url = ""
  On Error Resume Next
  If fs.FileExists(logf) Then
    Set f = fs.OpenTextFile(logf, 1)
    Do While Not f.AtEndOfStream
      line = f.ReadLine
      If InStr(line, "http://127.0.0.1:") > 0 Then url = Trim(Mid(line, InStr(line, "http://127.0.0.1:")))
    Loop
    f.Close
  End If
  On Error GoTo 0
  If url <> "" Then
    sh.Run "cmd /c start " & q & q & " " & q & url & q, 0, False
  Else
    Msg "Royal Billing is already running." & vbCrLf & vbCrLf & _
        "Look for the Billing window on the taskbar. If you don't see it, restart this PC and open Royal Billing again."
  End If
  fs.DeleteFolder lockDir, True
  WScript.Quit 0
End If

' ---- not running - start it fresh, saving its messages to a log file ----
sh.CurrentDirectory = here
' 7 = start minimised, without stealing focus. Output is appended to
' server-log.txt so the address can be found again later, and so errors
' can be checked if the app does not open.
sh.Run "cmd /c " & q & q & exe & q & " >> " & q & logf & q & " 2>&1" & q, 7, False

WScript.Sleep 1500
Set procs = wmi.ExecQuery("SELECT ProcessId FROM Win32_Process WHERE Name = 'BillingServer-Windows.exe'")
If procs.Count = 0 Then Msg "The billing server could not start." & vbCrLf & "See server-log.txt in the Royal Billing folder."
fs.DeleteFolder lockDir, True
