; Installer include for embedded-agent Desktop.
; Pulls in the upstream DSH installer script, then adds one behaviour:
; the portable `data` directory beside the application is preserved across uninstall.

!include "${__FILEDIR__}\..\..\dsh-plugin-desktop\build\installer.nsh"

; Move the portable data directory aside before electron-builder recursively
; deletes $INSTDIR. The sibling name lives on the same volume so Rename succeeds.
!macro customUnInstall
  IfFileExists "$INSTDIR\data\*.*" 0 emb_keep_absent
    IfFileExists "$INSTDIR.embedded-agent-keep\*.*" 0 +2
      RMDir /r "$INSTDIR.embedded-agent-keep"
    ClearErrors
    Rename "$INSTDIR\data" "$INSTDIR.embedded-agent-keep"
    IfErrors emb_keep_failed
      Goto emb_keep_absent
    emb_keep_failed:
      DetailPrint "embedded-agent Desktop: failed to preserve $INSTDIR\data"
  emb_keep_absent:
!macroend

; Runs after the stock uninstall section removed the program files: put the
; preserved data back under $INSTDIR\data so uninstall keeps user data in place.
!macro customUnInstallSection
Section "un.RestoreEmbeddedAgentData"
  IfFileExists "$INSTDIR.embedded-agent-keep\*.*" 0 emb_restore_done
    CreateDirectory "$INSTDIR"
    IfFileExists "$INSTDIR\data\*.*" 0 +2
      RMDir /r "$INSTDIR\data"
    Rename "$INSTDIR.embedded-agent-keep" "$INSTDIR\data"
  emb_restore_done:
SectionEnd
!macroend
