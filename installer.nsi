Unicode true
!define N "RETAIL LIFE - SUPERMARKET SIMULATOR"
!define U "Software\Microsoft\Windows\CurrentVersion\Uninstall\RetailLife"
Name "RETAIL LIFE : SUPERMARKET SIMULATOR"
OutFile "RetailLife-Setup.exe"
InstallDir "$LOCALAPPDATA\Programs\RetailLife"
RequestExecutionLevel user
SetCompressor zlib
Page directory
Page instfiles
UninstPage uninstConfirm
UninstPage instfiles
Section
 SetOutPath "$INSTDIR"
 File /r "dist\win-unpacked\*.*"
 WriteUninstaller "$INSTDIR\Uninstall.exe"
 CreateShortcut "$DESKTOP\${N}.lnk" "$INSTDIR\${N}.exe"
 CreateShortcut "$SMPROGRAMS\${N}.lnk" "$INSTDIR\${N}.exe"
 WriteRegStr HKCU "${U}" "DisplayName" "${N}"
 WriteRegStr HKCU "${U}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
SectionEnd
Section Uninstall
 Delete "$DESKTOP\${N}.lnk"
 Delete "$SMPROGRAMS\${N}.lnk"
 RMDir /r "$INSTDIR"
 DeleteRegKey HKCU "${U}"
SectionEnd
