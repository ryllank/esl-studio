; ESL-Studio installation script

;--------------------------------
; Build environment
;--------------------------------

!define PRODUCT_NAME ESL-Studio
!define PRODUCT_PUBLISHER "ESL Software"
!define ISIM_PRODUCT_PUBLISHER "ISIM International Simulation Limited"
!define PRODUCT_DESCRIPTION "ESL-Studio installation package"
!define PROGRAM_FILES_ROOT "ESL Software"
!define PRODUCT_WEB_SITE "https://www.isimsimulation.com"
!define PRODUCT_CONTACT "e-mail: support@isimsimulation.com"
!define PRODUCT_VERSION $%PRODUCT_VERSION%
!define PRODUCT_VERSION_MAJOR $%PRODUCT_VERSION_MAJOR%
!define PRODUCT_VERSION_MINOR $%PRODUCT_VERSION_MINOR%
!define TARGET $%_target%
!define SRC $%_SRC%
!define NAME ${PRODUCT_NAME}-${PRODUCT_VERSION}
!define DEFAULT_INSTDIR_BASE "${PROGRAM_FILES_ROOT}\esl-studio"
!define PRODUCT_UNINST_BASE "SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall"
!define ESLSTUDIO_SOLO_PRODUCT_UNINSTALL_KEY "${PRODUCT_UNINST_BASE}\${PRODUCT_NAME}"
!define ESL_ESLSTUDIO_PRODUCT_UNINSTALL_KEY "${PRODUCT_UNINST_BASE}\$Got_ESL-${PRODUCT_NAME}"
!define ESLSTUDIO_SOLO_PRODUCT_UNINSTALL_NAME "${NAME}"
!define ESL_ESLSTUDIO_PRODUCT_UNINSTALL_NAME "$Got_ESL ${NAME}"
!define ENVIRONMENT_KEY "SYSTEM\CurrentControlSet\Control\Session Manager\Environment"
!define ESLSTUDIO_SOLO_INSTALLED_KEY "SOFTWARE\${PRODUCT_PUBLISHER}\ESL-Studio" ; No need to say solo
!define ESLPRO_INSTALLED_KEY "SOFTWARE\${PRODUCT_PUBLISHER}\ESL-Pro"
!define ISIM_ESLPRO_INSTALLED_KEY "SOFTWARE\${ISIM_PRODUCT_PUBLISHER}\ESL-Pro"
!define ESLLITE_INSTALLED_KEY "SOFTWARE\${PRODUCT_PUBLISHER}\ESL-Lite"
!define ISIM_ESLLITE_INSTALLED_KEY "SOFTWARE\${ISIM_PRODUCT_PUBLISHER}\ESL-Lite"
!define README_FILE "$INSTDIR\docs\readme.txt"
!define ESLSTUDIOFILE "ESL.eslstudiofile"
!define ESLSTUDIO_SOLO_FILE_ASSOCIATION "ESL-Studio (solo) application file" ; Must be same in all installers using it
!define ESL_ESLSTUDIO_FILE_ASSOCIATION "$Got_ESL ESL-Studio application file"
!define ESLSTUDIO_SOLO_LINK_NAME "ESL-Studio (solo)"
!define ESL_ESLSTUDIO_LINK_NAME "$Got_ESL ESL-Studio"
!define ESLSTUDIO_SOLO_UNINSTALL_LINK_NAME "Uninstall ESL-Studio (solo)"
!define ESLSTUDIO_SOLO_UNINSTALL_EXE "Uninstall-ESL-Studio"
!define ESL_ESLSTUDIO_UNINSTALL_LINK_NAME "Uninstall $Got_ESL ESL-Studio"
!define ESL_ESLSTUDIO_UNINSTALL_EXE "Uninstall-$Got_ESL-ESL-Studio"

; Texts for MUI
!define NL "$\r$\n"
; for Welcome Page
!define EXITBUTTONTEXT "Exit"
!define WELCOMEPAGE_GUIDANCE_TEXT_DEFAULT \
"This will guide you through the installation of ${NAME}."
!define WELCOMEPAGE_GUIDANCE_TEXT_CANNOT_INSTALL \
"Cannot do the installation of ${NAME} at this time."
!define WELCOMEPAGE_RECOMMENDATION_TEXT_DEFAULT \
"${NL}${NL}It is recommended that you close all other applications before installing. This will make it possible to update relevant system files without having to reboot your computer."
!define AND_FOUND_TEXT " and found "
!define ESLSTUDIO_COMPONENT_TEXT_CAN_HAVE \
"which can have an ESL-Studio component"
!define ESLSTUDIO_COMPONENT_TEXT_HAS \
"which has an ESL-Studio-$Got_ESL_ESLStudio_Version component"
!define CAN_INSTALL_IN_ESL_TEXT \
"$Got_ESL-$Got_ESL_Version $InESL_ESLStudioComponentText"
!define CANNOT_INSTALL_IN_ESL_TEXT \
"$Got_ESL-$Got_ESL_Version which cannot have an ESL-Studio component"
!define PREVIOUS_SOLO_NOT_REPLACEABLE_HIGHER_VERSION_TEXT \
" (higher version than this - will need to uninstall to replace)"
!define PREVIOUS_SOLO_NOT_REPLACEABLE_INVALID_VERSION_TEXT \
" (an invalid version - will need to uninstall to replace)"
!define PREVIOUS_SOLO_TEXT \
"a previous installation of ${PRODUCT_NAME} (solo) $Got_ESLStudio_Solo_Version$PreviousSoloNotReplaceableText"
!define CANNOT_INSTALL_SOLO_TEXT_HIGHER_VERSION \
"${NL}${NL}The previously installed ${NAME} has a higher version, so this installation cannot continue.${NL}${NL}You should explicitly uninstall it before re-running this installer."
!define CANNOT_INSTALL_SOLO_TEXT_INVALID_VERSION \
"${NL}${NL}The previously installed ${NAME} has an invalid version, so this installation cannot continue.${NL}${NL}You should explicitly uninstall it before re-running this installer."
!define WELCOMEPAGE_TEXT_ADDITIONAL_TEXT \
"${NL}${NL}Found $CanInstallInESLText$CannotInstallInESLText$AndFound$PreviousSoloText.$CannotInstallSoloText"
!define WELCOMEPAGE_CLICK_TEXT_DEFAULT \
"Click Next to continue"
!define WELCOMEPAGE_CLICK_TEXT_TO_EXIT \
"Click Exit to quit the installation"
; for AskIfDoInstallInESL MessageBox
!define ESLSTUDIO_REPLACEMENT_TEXT \
" to replace its current ESL-Studio-$Got_ESL_ESLStudio_Version component"
!define ASK_SELECTION_TEXT_CAN_SOLO \
"${NL}${NL}Select Yes to install in ESL, No to install ESL-Studio solo (independent from ESL installation) or Cancel to exit the installation."
!define ASK_SELECTION_TEXT_CANNOT_SOLO \
"${NL}${NL}Note: To install ESL-Studio solo you need to Cancel and uninstall the previous ESL-Studio solo explicitly.${NL}${NL}Select OK to install in ESL or Cancel to exit the installation."
!define ASK_ESL_TEXT \
"Found $CanInstallInESLText.${NL}${NL}Do you want to install this ${NAME} in the $Got_ESL-$Got_ESL_Version installation$ESLStudioReplacementText?$AskSelectionText"
!define ASK_QUIT_TEXT \
"Are you sure you want to quit ${NAME} Setup"
; for Components Page
!define INSTALLBUTTONTEXT "&INSTALL"
!define COMPONENTSPAGE_TEXT_TOP_ADDITIONAL_SOLO \
" for ESL-Studio (solo)."
!define COMPONENTSPAGE_TEXT_TOP_ADDITIONAL_IN_ESL \
" into ESL."
!define COMPONENTSPAGE_CLICK_TEXT_DEFAULT \
"${NL}Click Next to continue"
!define COMPONENTSPAGE_CLICK_TEXT_INSTALL \
"${NL}Click INSTALL to start the installation" #works - on new line (but not spaced out as well as I'd like)
; for Directory Page (via DirText)
!define DIRTEXT_TEXT \
"Installing ${NAME} in the destination folder below. To install in a different folder, click Browse and select another folder.$DirTextAdditionalText$_CLICK"
!define DIRTEXT_ADDITIONAL_TEXT_DEFAULT \
"${NL}${NL}" ; Have blank line before standard Click text
!define DIRTEXT_ADDITIONAL_TEXT_LOCATION \
"${NL}Note: This has been initially set to the same location $\"$Got_ESLStudio_Solo_InstallLocation$\" as the previous installation ($PreviousVersionStatus version $Got_ESLStudio_Solo_Version) which it will replace.${NL}${NL}" ; Tried having a blank line before this, but wouldn't fit on dialog

;--------------------------------
; General
;--------------------------------

Name ${NAME}
OutFile ${TARGET}
;;; SetCompressor /SOLID LZMA

RequestExecutionLevel admin	# if not granted installation just doesn't go ahead

BrandingText " " # remove Nullsoft watermark

DirText \
"${DIRTEXT_TEXT}" \
	"" "" ""

InstallButtonText ${INSTALLBUTTONTEXT} # Want it to look more important than just Install (but can't be bigger)

;--------------------------------
; Includes
;--------------------------------

!include "LogicLib.nsh"
!include "x64.nsh"
!include "FileFunc.nsh"
!include "MUI2.nsh"
!include "EslNsisUtils.nsh"

!insertmacro GetParameters
!insertmacro GetOptions

;--------------------------------
; Variables
;--------------------------------

Var Trace

Var StartMenuFolder
Var DateTime

Var Got_ESLStudio_Solo_Installed		# = <datetime-string>|"" - test for ESLStudio Solo present
Var Got_ESLStudio_Solo_Version			# = <version-string>|""
Var Got_ESLStudio_Solo_StartMenuFolder	# folder name for ESLStudio Solo in Start Menu pseudo file directory
Var Got_ESLStudio_Solo_InstallLocation	# where ESLStudio Solo is installed
Var Got_ESLPro_Installed				# = <datetime-string>|"" - test for ESL-Pro present
Var Got_ESLLite_Installed				# = <datetime-string>|"" - test for ESL-Lite present
Var Got_ESL_in_ISIM						# = "TRUE"|""
Var Got_ESLDIR							# location of current ESL - from ESLDIR env-var
Var Got_ESL								# = "ESL-Pro"|"ESL-Lite"|"" - test for either ESL
Var Got_ESL_Version						# = <version-string>|"" (either ESL)
Var Got_ESL_StartMenuFolder				# folder name for (either) ESL in Start Menu pseudo file directory
Var Got_ESL_ESLStudio_Version			# = <version-string>|"" - test for ESL ESL-Studio present
Var Got_ESL_ESLStudio_InstallLocation	# location ESL ESLStudio if has an uninstaller | ""

Var This_Operation				# = "Installing"|"Uninstalling"
Var This_ESLDIR					# from INSTDIR when uninstall
Var PreviousLocation
Var PreviousVersion
Var Product_Uninstall_Key
Var Uninstall_Name
Var Uninstall_Exe
Var Uninstall_Location

Var CanInstallInESLText
Var CannotInstallInESLText
Var InESL_ESLStudioComponentText
Var PreviousSoloText
Var PreviousSoloNotReplaceableText
Var CannotInstallSoloText
Var AndFound
Var DoInstallInESL					# = "ESL-Pro"|"ESL-Lite"|""
Var PreviousVersionStatus
Var UninstallStr
Var UninstallCmd
Var WelcomePageGuidanceText
Var WelcomePageRecommendationText
Var WelcomePageTextAdditionalText
Var WelcomePageClickText
Var AskESLText
Var ESLStudioReplacementText
Var AskSelectionText
Var ComponentsPageTextTopAdditionalText
Var ComponentsPageClickText
Var DirTextAdditionalText
Var InitInstDir
Var InitUnInstDir
Var Par_Installation				# from command line /INSTALLATION - from an ESL installer we expect "ESL-Pro"|"ESL-Lite"|""
Var Par_Examples					# from command line /EXAMPLES - from an ESL installer we expect "EXCLUDE"|""
Var Par_Isim						# from command line /ISIM - from an ESL installer we expect "TRUE"|""
Var Par_StartMenu					# from command line /STARTMENU - from an ESL installer
Var Par_EslVersion					# from command line /ESLVERSION - from an ESL installer
Var SilentInstallation				# = ""|"SOLO"|"ESL"
Var DoUninstallInESL				# = "ESL-Pro"|"ESL-Lite"|""
Var Current_File_Association

;--------------------------------
; MUI Settings
;--------------------------------

!define MUI_COMPONENTSPAGE_SMALLDESC
!define MUI_ABORTWARNING
!define MUI_ICON "esl.ico"
!define MUI_UNICON "esl.ico"

!define MUI_FINISHPAGE_SHOWREADME "${README_FILE}"
!define MUI_FINISHPAGE_NOAUTOCLOSE
!define MUI_FINISHPAGE_SHOWREADME_FUNCTION "OpenReadMe"

!define MUI_HEADERIMAGE
!define MUI_HEADERIMAGE_RIGHT
!define MUI_HEADERIMAGE_BITMAP "header.bmp"

!define MUI_WELCOMEFINISHPAGE_BITMAP "sidebar.bmp"
!define MUI_UNWELCOMEFINISHPAGE_BITMAP "sidebar.bmp"

!define MUI_UNFINISHPAGE_NOAUTOCLOSE

;--------------------------------
; Pages
;--------------------------------

; Welcome Page
!define MUI_WELCOMEPAGE_TEXT \
"$WelcomePageGuidanceText$WelcomePageRecommendationText$WelcomePageTextAdditionalText${NL}${NL}$WelcomePageClickText"
!define MUI_PAGE_CUSTOMFUNCTION_PRE WelcomePagePreCallback
!define MUI_PAGE_CUSTOMFUNCTION_LEAVE WelcomePageLeaveCallback
!insertmacro MUI_PAGE_WELCOME

; License Page
!insertmacro MUI_PAGE_LICENSE "ESLStudio-Licence.rtf"

; Components Page
!define MUI_COMPONENTSPAGE_TEXT_TOP "Check the components you want to install and uncheck the components you don't want to install$ComponentsPageTextTopAdditionalText$ComponentsPageClickText"
!define MUI_PAGE_CUSTOMFUNCTION_PRE ComponentsPagePreCallback
!insertmacro MUI_PAGE_COMPONENTS

; Directory Page
!define MUI_PAGE_CUSTOMFUNCTION_PRE DirectoryPagePreCallback
!insertmacro MUI_PAGE_DIRECTORY

; Start Menu Page
!define MUI_STARTMENUPAGE_REGISTRY_ROOT "HKLM"
!define MUI_STARTMENUPAGE_REGISTRY_KEY "SOFTWARE\${PRODUCT_PUBLISHER}\${PRODUCT_NAME}"
!define MUI_STARTMENUPAGE_REGISTRY_VALUENAME "Start Menu Folder"
!define MUI_STARTMENUPAGE_DEFAULTFOLDER "${PRODUCT_NAME}"
!define MUI_PAGE_CUSTOMFUNCTION_PRE StartMenuPagePreCallback
!insertmacro MUI_PAGE_STARTMENU Application $StartMenuFolder

; Install Files Page
!insertmacro MUI_PAGE_INSTFILES

; Finish Page
!insertmacro MUI_PAGE_FINISH

; Uninstall pages
!insertmacro MUI_UNPAGE_WELCOME
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_UNPAGE_FINISH

;--------------------------------
; Languages
;--------------------------------

!insertmacro MUI_LANGUAGE "English"

;--------------------------------
; Functions
;--------------------------------

Function .onInit
	StrCpy $This_Operation == "Installing"

	${IfNot} ${RunningX64}
		MessageBox MB_OK|MB_ICONSTOP "${PRODUCT_NAME} must be installed on 64-bit Windows."
		Abort
	${EndIf}

	SetShellVarContext all

	StrCpy $InitInstDir "$INSTDIR"

	${If} ${RunningX64}
		SetRegView 64
	${EndIf}
	
	${If} ${RunningX64}
		${If} "$InitInstDir" == ""
			StrCpy $INSTDIR "$PROGRAMFILES64\${DEFAULT_INSTDIR_BASE}"
		${Else}
			StrCpy $INSTDIR "$PROGRAMFILES\${DEFAULT_INSTDIR_BASE}"
		${EndIf}
	${EndIf}

	Call CheckInitParameters

	Call GetCurrentInstallations

	${If} $SilentInstallation == ""
		Call SeeIfCanInstallInESL
		Call SetupForWelcomePage
	${Else}
		Call SetupSilentInstallation
	${EndIf}

##	MessageBox MB_OK "<.onInit:$\n\
##WelcomePageTextAdditionalText=$WelcomePageTextAdditionalText"
FunctionEnd

Function un.onInit
	StrCpy $This_Operation == "Uninstalling"

	SetShellVarContext all

	StrCpy $InitUnInstDir $INSTDIR
	
	${GetParameters} $R0
	ClearErrors
	${GetOptions} $R0 "/TRACE=" $Trace

	${If} ${RunningX64}
		SetRegView 64
	${EndIf}

	Call un.GetCurrentInstallations

    # To determine if *this* uninstaller is from a Solo install or a
    # from an ESL[-Pro/Lite] incorporated (original or inserted) install
    # we cant use values from install - they're not embedded when unstaller is created
    # it seems we cant use the name of the uninstaller executable
    # we cant rely on the command line as user may uninstall directly
    # so test if the $INSTDIR given to the uninstaller is on the current ESLDIR. 
	${If} $InitUnInstDir == "$Got_ESLDIR\esl-studio"
		StrCpy $DoUninstallInESL "$Got_ESL"
	${EndIf}

	${If} $Trace != ""
		MessageBox MB_OK ">un.onInit INSTDIR=$INSTDIR$\n\
DoUninstallInESL=$DoUninstallInESL$\n\
"
	${EndIf}
FunctionEnd

Function CheckInitParameters

	${GetParameters} $R0
	ClearErrors
	${GetOptions} $R0 "/TRACE=" $Trace
	${GetOptions} $R0 "/INSTALLATION=" $Par_Installation
	${GetOptions} $R0 "/EXAMPLES=" $Par_Examples
	${GetOptions} $R0 "/ISIM=" $Par_Isim
	${GetOptions} $R0 "/STARTMENU=" $Par_StartMenu
	${GetOptions} $R0 "/ESLVERSION=" $Par_EslVersion

	${If} $Trace != ""
		MessageBox MB_OK ">CheckInitParameters INSTDIR=$INSTDIR$\n\
EXEPATH=$EXEPATH$\n\
EXEFILE=$EXEFILE$\n\
R0=$R0$\n\
Par_Installation=$Par_Installation$\n\
Par_Examples=$Par_Examples$\n\
Par_Isim=$Par_Isim$\n\
Par_StartMenu=$Par_StartMenu$\n\
Par_EslVersion=$Par_StartMenu$\n\
"
	${EndIf}
	
	${If} ${Silent}
		${If} $Par_Installation == "ESL-Lite"
		${OrIf} $Par_Installation == "ESL-Pro"
			StrCpy $SilentInstallation "ESL"
		${Else}
			StrCpy $SilentInstallation "SOLO"
		${EndIf}
	${EndIf}

	${If} $Trace != ""
		MessageBox MB_OK "<CheckInitParameters SilentInstallation=$SilentInstallation"
	${EndIf}

FunctionEnd

!macro GET_CURRENT_INSTALLATIONS un
Function ${un}GetCurrentInstallations
	# Look for ESL-Studio Solo
	ReadRegStr $Got_ESLStudio_Solo_Installed HKLM "${ESLSTUDIO_SOLO_INSTALLED_KEY}" "Installed"
	${If} $Got_ESLStudio_Solo_Installed != ""
		ReadRegStr $Got_ESLStudio_Solo_Version HKLM "${ESLSTUDIO_SOLO_INSTALLED_KEY}" "Version"
		ReadRegStr $Got_ESLStudio_Solo_StartMenuFolder HKLM "${ESLSTUDIO_SOLO_INSTALLED_KEY}" "Start Menu Folder"
		ReadRegStr $Got_ESLStudio_Solo_InstallLocation HKLM "${ESLSTUDIO_SOLO_PRODUCT_UNINSTALL_KEY}" "InstallLocation"
    ${EndIf}

	# Look for ESL (either ESL-Pro or ESL-Lite)
	StrCpy $Got_ESL_in_ISIM ""
	ReadRegStr $Got_ESLPro_Installed HKLM "${ESLPRO_INSTALLED_KEY}" "Installed"
	${If} $Got_ESLPro_Installed == ""
		ReadRegStr $Got_ESLPro_Installed HKLM "${ISIM_ESLPRO_INSTALLED_KEY}" "Installed"
		${If} $Got_ESLPro_Installed != ""
			StrCpy $Got_ESL_in_ISIM "TRUE"
		${EndIf}
	${EndIf}
	ReadRegStr $Got_ESLLite_Installed HKLM "${ESLLITE_INSTALLED_KEY}" "Installed"
	${If} $Got_ESLLite_Installed == ""
		ReadRegStr $Got_ESLLite_Installed HKLM "${ISIM_ESLLITE_INSTALLED_KEY}" "Installed"
		${If} $Got_ESLLite_Installed != ""
			StrCpy $Got_ESL_in_ISIM "TRUE"
		${EndIf}
	${EndIf}
	ReadRegStr $Got_ESLDIR HKLM "${ENVIRONMENT_KEY}" "ESLDIR"
	# Look for ESL ESL-Studio in the ESL
	${If} $Got_ESLPro_Installed != ""
		StrCpy $Got_ESL "ESL-Pro"
		${If} $Got_ESL_in_ISIM == ""
			ReadRegStr $Got_ESL_Version HKLM "${ESLPRO_INSTALLED_KEY}" "Version"
			ReadRegStr $Got_ESL_StartMenuFolder HKLM "${ESLPRO_INSTALLED_KEY}" "Start Menu Folder"
			ReadRegStr $Got_ESL_ESLStudio_Version HKLM "SOFTWARE\${PRODUCT_PUBLISHER}\ESL-Pro" "ESL-Studio-Version"
        ${Else}
			ReadRegStr $Got_ESL_Version HKLM "${ISIM_ESLPRO_INSTALLED_KEY}" "Version"
			ReadRegStr $Got_ESL_StartMenuFolder HKLM "${ISIM_ESLPRO_INSTALLED_KEY}" "Start Menu Folder"
			ReadRegStr $Got_ESL_ESLStudio_Version HKLM "SOFTWARE\${ISIM_PRODUCT_PUBLISHER}\ESL-Pro" "ESL-Studio-Version"
		${EndIf}
	${ElseIf} $Got_ESLLite_Installed != ""
		StrCpy $Got_ESL "ESL-Lite"
		${If} $Got_ESL_in_ISIM == ""
			ReadRegStr $Got_ESL_Version HKLM "${ESLLITE_INSTALLED_KEY}" "Version"
			ReadRegStr $Got_ESL_StartMenuFolder HKLM "${ESLLITE_INSTALLED_KEY}" "Start Menu Folder"
			ReadRegStr $Got_ESL_ESLStudio_Version HKLM "SOFTWARE\${PRODUCT_PUBLISHER}\ESL-Lite" "ESL-Studio-Version"
		${Else}
			ReadRegStr $Got_ESL_Version HKLM "${ISIM_ESLLITE_INSTALLED_KEY}" "Version"
			ReadRegStr $Got_ESL_StartMenuFolder HKLM "${ISIM_ESLLITE_INSTALLED_KEY}" "Start Menu Folder"
			ReadRegStr $Got_ESL_ESLStudio_Version HKLM "SOFTWARE\${ISIM_PRODUCT_PUBLISHER}\ESL-Lite" "ESL-Studio-Version"
		${EndIf}
	${EndIf}
	${If} $Got_ESL_ESLStudio_Version != ""
		ReadRegStr $Got_ESL_ESLStudio_InstallLocation HKLM "${ESL_ESLSTUDIO_PRODUCT_UNINSTALL_KEY}" "InstallLocation"
	${EndIf}

	# Special legacy case
	${If} $Got_ESL_ESLStudio_Version == ""
	${AndIf} $Got_ESLDIR != ""
	${AndIf} ${FileExists} "$Got_ESLDIR\esl-studio\bin"
		# Must be on the original ESL v8.3.0.1 which originally contained 1.2.0.30
		## Note to self: when install in ESL have to set ESL-Studio-Version etc
		StrCpy $Got_ESL_ESLStudio_Version "1.2.0.30"
	${EndIf}

	# Validate ESL ESL-Studio installed properly in ESL installation
	${If} $Got_ESL_ESLStudio_Version != ""
	${AndIf} $Got_ESL_ESLStudio_InstallLocation != ""
		${If} $Got_ESLDIR == ""
			MessageBox MB_OK "Problem: ESL ESL-Studio apparently installed in $Got_ESL_ESLStudio_InstallLocation but no ESLDIR directory"
			Abort
		${ElseIf} $Got_ESL_ESLStudio_InstallLocation != "$Got_ESLDIR\esl-studio"
			MessageBox MB_OK "Problem: ESL ESL-Studio installed in $Got_ESL_ESLStudio_InstallLocation not in $Got_ESLDIR\esl-studio"
			Abort
		${EndIf}
	${EndIf}

# Cant have MessageBox active when uninstall previous installation (even with ExecWait) because may be installing on same directory (and wont wait for this). So only for not Silent.
	${If} $Trace != ""
		MessageBox MB_OK "<${un}GetCurrentInstallations:$\n\
Got_ESLStudio_Solo_Installed=$Got_ESLStudio_Solo_Installed$\n\
Got_ESLStudio_Solo_Version=$Got_ESLStudio_Solo_Version$\n\
Got_ESLStudio_Solo_InstallLocation=$Got_ESLStudio_Solo_InstallLocation$\n\
Got_ESL_in_ISIM=$Got_ESL_in_ISIM$\n\
Got_ESLDIR=$Got_ESLDIR$\n\
Got_ESL=$Got_ESL$\n\
Got_ESL_Version=$Got_ESL_Version$\n\
Got_ESL_StartMenuFolder=$Got_ESL_StartMenuFolder$\n\
Got_ESL_ESLStudio_Version=$Got_ESL_ESLStudio_Version$\n\
Got_ESL_ESLStudio_InstallLocation=$Got_ESL_ESLStudio_InstallLocation$\n\
"
	${EndIf}
FunctionEnd
!macroend

!insertmacro GET_CURRENT_INSTALLATIONS ""
!insertmacro GET_CURRENT_INSTALLATIONS "un."

Function SetupSilentInstallation
	${If} $Trace != ""
		MessageBox MB_OK ">SetupSilentInstallation $SilentInstallation:$\n\
Par_Installation=$Par_Installation$\n\
INSTDIR=$INSTDIR$\n\
InitInstDir=$InitInstDir$\n\
Got_ESL_ESLStudio_InstallLocation=$Got_ESL_ESLStudio_InstallLocation$\n\
StartMenuFolder=$StartMenuFolder$\n\
Got_ESLStudio_Solo_StartMenuFolder=$Got_ESLStudio_Solo_StartMenuFolder$\n\
"
	${EndIf}
	${If} $SilentInstallation == "ESL"
		StrCpy $DoInstallInESL "$Par_Installation"
		StrCpy $0 "$InitInstDir" "" -11 # get the last 11 chars
		${If} $0 == "\esl-studio" 				# is the standard path within ESL for the esl-studio
			StrCpy $This_ESLDIR "$InitInstDir" -11	# remove that to get the ESLDIR - wiil install under that subdirectory later
		${Else}
			StrCpy $This_ESLDIR "$InitInstDir"	# use whole of supplied INSTDIR
		${EndIf}
		${If} "$Got_ESL" == "" # We assume this silent (command line) installation must have been invoked *during* an ESL_x installation
			StrCpy $Got_ESL "$DoInstallInESL"
			StrCpy $Got_ESL_in_ISIM $Par_Isim
			StrCpy $Got_ESL_StartMenuFolder $Par_StartMenu
			StrCpy $Got_ESL_Version $Par_EslVersion
		${ElseIf} "$Got_ESL" != "$DoInstallInESL"
			MessageBox MB_OK "Problem: Found an $Got_ESL installation - when expecting $DoInstallInESL"
			Abort
		${EndIf}
		${If} "$Got_ESLDIR" == ""
			StrCpy $Got_ESLDIR "$This_ESLDIR"
		${ElseIf} "$Got_ESLDIR" != "$This_ESLDIR"
			MessageBox MB_OK "Problem: Found $Got_ESLDIR ESLDIR location - when expecting $This_ESLDIR"
			Abort
		${EndIf}
	${Else} # we have to set up stuff for silent solo installation
		${If} $InitInstDir == ""
		${AndIf} $Got_ESLStudio_Solo_InstallLocation != ""
			StrCpy $INSTDIR $Got_ESLStudio_Solo_InstallLocation
		${EndIf}
		${If} $Got_ESLStudio_Solo_StartMenuFolder != ""
			StrCpy $StartMenuFolder $Got_ESLStudio_Solo_StartMenuFolder
		${EndIf}
	${EndIf}
	
	${If} $Trace != ""
		MessageBox MB_OK "<SetupSilentInstallation $SilentInstallation:$\n\
DoInstallInESL=$DoInstallInESL$\n\
Got_ESL_in_ISIM=$Got_ESL_in_ISIM$\n\
Got_ESLDIR=$Got_ESLDIR$\n\
Got_ESL=$Got_ESL$\n\
Got_ESL_Version=$Got_ESL_Version$\n\
Got_ESL_StartMenuFolder=$Got_ESL_StartMenuFolder$\n\
InitInstDir=$InitInstDir$\n\
INSTDIR=$INSTDIR$\n\
StartMenuFolder=$StartMenuFolder$\n\
"
	${EndIf}
FunctionEnd

Function SeeIfCanInstallInESL
##	MessageBox MB_OK ">SeeIfCanInstallInESL Got_ESL_Version=$Got_ESL_Version"
	StrCpy $CanInstallInESLText ""
	StrCpy $CannotInstallInESLText ""
	StrCpy $InESL_ESLStudioComponentText ""
	${If} $Got_ESL_Version != ""
		${EslNsisCompareValidVersions} $0 $Got_ESL_Version "8.3.0.1" # min ESL version that we allow for InstallInESL
		${If} $0 == "higher"
		${OrIf} $0 == "same"
			StrCpy $InESL_ESLStudioComponentText "${ESLSTUDIO_COMPONENT_TEXT_CAN_HAVE}"
			${If} $Got_ESL_ESLStudio_Version != ""
				StrCpy $InESL_ESLStudioComponentText "${ESLSTUDIO_COMPONENT_TEXT_HAS}"
			${EndIf}
			StrCpy $CanInstallInESLText "${CAN_INSTALL_IN_ESL_TEXT}"
		${Else}
			StrCpy $CannotInstallInESLText "${CANNOT_INSTALL_IN_ESL_TEXT}"
		${EndIf}
	${EndIf}
##	MessageBox MB_OK "<SeeIfCanInstallInESL CanInstallInESLText=$CanInstallInESLText CannotInstallInESLText=$CannotInstallInESLText"
FunctionEnd

Function SetupForWelcomePage
	StrCpy $WelcomePageGuidanceText "${WELCOMEPAGE_GUIDANCE_TEXT_DEFAULT}"
	StrCpy $WelcomePageRecommendationText "${WELCOMEPAGE_RECOMMENDATION_TEXT_DEFAULT}"
	StrCpy $CannotInstallSoloText ""
	StrCpy $AndFound ""
	StrCpy $PreviousSoloText ""
	StrCpy $PreviousSoloNotReplaceableText ""
	${If} $CanInstallInESLText != ""
	${OrIf} $CannotInstallInESLText != ""
	${OrIf} $Got_ESLStudio_Solo_Installed != ""
		${If} $CanInstallInESLText != ""
		${OrIf} $CannotInstallInESLText != ""
			${If} $Got_ESLStudio_Solo_Installed != ""
				StrCpy $AndFound "${AND_FOUND_TEXT}"
			${EndIf}
		${EndIf}
	${EndIf}
	${If} $Got_ESLStudio_Solo_Installed != ""
		${EslNsisCompareValidVersions} $PreviousVersionStatus $Got_ESLStudio_Solo_Version ${PRODUCT_VERSION}
##		MessageBox MB_OK "-SetupForWelcomePage Got_ESLStudio_Solo_Installed=$Got_ESLStudio_Solo_Installed $\n\
##Got_ESLStudio_Solo_Version=$Got_ESLStudio_Solo_Version $\n\
##PRODUCT_VERSION=${PRODUCT_VERSION} $\n\
##PreviousVersionStatus=$PreviousVersionStatus"
		${If}  $PreviousVersionStatus == "lower" ; Change "lower" to "older" for display clarification later in DIRTEXT_ADDITIONAL_TEXT_LOCATION
			StrCpy $PreviousVersionStatus "older"
		${EndIf}
		${If} $PreviousVersionStatus == "higher"
			StrCpy $PreviousSoloNotReplaceableText "${PREVIOUS_SOLO_NOT_REPLACEABLE_HIGHER_VERSION_TEXT}"
			${If} $CanInstallInESLText == ""
				StrCpy $CannotInstallSoloText "${CANNOT_INSTALL_SOLO_TEXT_HIGHER_VERSION}"
			${EndIf}
		${ElseIf} $PreviousVersionStatus == "invalid"
			StrCpy $PreviousSoloNotReplaceableText "${PREVIOUS_SOLO_NOT_REPLACEABLE_INVALID_VERSION_TEXT}"
			${If} $CanInstallInESLText == ""
				StrCpy $CannotInstallSoloText "${CANNOT_INSTALL_SOLO_TEXT_INVALID_VERSION}"
			${EndIf}
		${EndIf}
		StrCpy $PreviousSoloText "${PREVIOUS_SOLO_TEXT}"
	${EndIf}
	${If} $CanInstallInESLText != ""
	${OrIf} $CannotInstallInESLText != ""
	${OrIf} $Got_ESLStudio_Solo_Installed != ""
		StrCpy $WelcomePageTextAdditionalText "${WELCOMEPAGE_TEXT_ADDITIONAL_TEXT}"
	${EndIf}
##	MessageBox MB_OK "<SetupWelcomePage CanInstallInESLText=$CanInstallInESLText"
FunctionEnd

Function WelcomePagePreCallback
	StrCpy $WelcomePageClickText "${WELCOMEPAGE_CLICK_TEXT_DEFAULT}"
	${If} $CanInstallInESLText == ""
	${AndIf} $PreviousSoloNotReplaceableText != ""
		SendMessage $mui.Button.Next ${WM_SETTEXT} 0 "STR:${EXITBUTTONTEXT}"

		StrCpy $WelcomePageGuidanceText "${WELCOMEPAGE_GUIDANCE_TEXT_CANNOT_INSTALL}"
		StrCpy $WelcomePageRecommendationText ""
		StrCpy $WelcomePageClickText "${WELCOMEPAGE_CLICK_TEXT_TO_EXIT}"
	${Endif}
FunctionEnd

Function WelcomePageLeaveCallback
	${If} $CanInstallInESLText == ""
	${AndIf} $PreviousSoloNotReplaceableText != ""
		Quit
	${Endif}
FunctionEnd

Function AskIfDoInstallInESL
##	MessageBox MB_OK ">AskIfDoInstallInESL Got_ESL_Version=$Got_ESL_Version CannotInstallSoloText=$CannotInstallSoloText"
	ask:
	StrCpy $DoInstallInESL ""
	StrCpy $ESLStudioReplacementText ""
	${If} $CanInstallInESLText != ""
		${If} $Got_ESL_ESLStudio_Version != ""
			StrCpy $ESLStudioReplacementText "${ESLSTUDIO_REPLACEMENT_TEXT}"
		${EndIf}
		${If} $PreviousSoloNotReplaceableText == "" ; you can install solo
			StrCpy $AskSelectionText "${ASK_SELECTION_TEXT_CAN_SOLO}"
			StrCpy $AskESLText "${ASK_ESL_TEXT}"
			MessageBox MB_YESNOCANCEL|MB_ICONQUESTION $AskESLText IDNO no IDCANCEL ask_quit
			StrCpy $DoInstallInESL "$Got_ESL" ; yes
			no: ; no
		${Else} ; you can't install solo
			StrCpy $AskSelectionText "${ASK_SELECTION_TEXT_CANNOT_SOLO}"
			StrCpy $AskESLText "${ASK_ESL_TEXT}"
			MessageBox MB_OKCANCEL|MB_ICONQUESTION $AskESLText IDCANCEL ask_quit
			StrCpy $DoInstallInESL "$Got_ESL"
		${EndIf}
	${EndIf}
##	MessageBox MB_OK "<AskIfDoInstallInESL DoInstallInESL=$DoInstallInESL"
	Return
	ask_quit:
	MessageBox MB_YESNO|MB_ICONEXCLAMATION "${ASK_QUIT_TEXT}" IDNO ask
	Quit ; Cancel button - exits the installation
FunctionEnd

Function ComponentsPagePreCallback
##	MessageBox MB_OKCANCEL|MB_ICONQUESTION ">ComponentsPagePreCallback $DoInstallInESL : $INSTDIR$\nOK to continue - Cancel to Abort" IDOK continue
##		Abort
##	continue:
	Call AskIfDoInstallInESL

	StrCpy $ComponentsPageTextTopAdditionalText "${COMPONENTSPAGE_TEXT_TOP_ADDITIONAL_SOLO}"
	StrCpy $ComponentsPageClickText "${COMPONENTSPAGE_CLICK_TEXT_DEFAULT}"
	${If} $DoInstallInESL != "" ; Doing InstallInESL so  to set Next button to INSTALL
		;Set text on this page's Next button for INSTALL
		SendMessage $mui.Button.Next ${WM_SETTEXT} 0 "STR:${INSTALLBUTTONTEXT}"

		StrCpy $ComponentsPageTextTopAdditionalText "${COMPONENTSPAGE_TEXT_TOP_ADDITIONAL_IN_ESL}"
		StrCpy $ComponentsPageClickText "${COMPONENTSPAGE_CLICK_TEXT_INSTALL}"

	${EndIf}
##	MessageBox MB_OK "ComponentsPagePreCallback continuing ComponentsPageClickText=$ComponentsPageClickText"
FunctionEnd

Function DirectoryPagePreCallback
##	MessageBox MB_OK ">DirectoryPagePreCallback DoInstallInESL=$DoInstallInESL Got_ESLStudio_Solo_InstallLocation=$Got_ESLStudio_Solo_InstallLocation PreviousVersionStatus=$PreviousVersionStatus INSTDIR=$INSTDIR"
	${If} $DoInstallInESL != "" ; Doing InstallInESL so don't select an installation directory
		Abort
	${Else}
		StrCpy $DirTextAdditionalText "${DIRTEXT_ADDITIONAL_TEXT_DEFAULT}"
		StrCpy $1 ""
		${If} $Got_ESLStudio_Solo_InstallLocation != ""
			StrCpy $DirTextAdditionalText "${DIRTEXT_ADDITIONAL_TEXT_LOCATION}"
			StrCpy $INSTDIR $Got_ESLStudio_Solo_InstallLocation
		${EndIf}
	${EndIf}
##	MessageBox MB_OK "<DirectoryPagePreCallback DirTextAdditionalText=$DirTextAdditionalText INSTDIR=$INSTDIR"
FunctionEnd

Function StartMenuPagePreCallback
##	MessageBox MB_OKCANCEL|MB_ICONQUESTION ">StartMenuPagePreCallback $DoInstallInESL$\nOK to continue - Cancel to Abort" IDOK continue
##		Abort
##	continue:
	${If} $DoInstallInESL != "" ; Doing InstallInESL so don't set short-cuts in start menu
		Abort
	${EndIf}
	##StrCpy $ESLStudio_ProductPublisher "${PRODUCT_PUBLISHER}"
##	MessageBox MB_OK "StartMenuPagePreCallback continuing"
FunctionEnd

Function UninstallPreviousInstallation
	${If} $Trace != ""
		MessageBox MB_OK ">UninstallPreviousInstallation DoInstallInESL=$DoInstallInESL"
	${EndIf}
	${If} $DoInstallInESL == "" ; Doing solo (standalone)
		StrCpy $Product_Uninstall_Key "${ESLSTUDIO_SOLO_PRODUCT_UNINSTALL_KEY}"
		StrCpy $PreviousLocation $Got_ESLStudio_Solo_InstallLocation
		StrCpy $PreviousVersion $Got_ESLStudio_Solo_Version
	${Else}
		StrCpy $Product_Uninstall_Key "${ESL_ESLSTUDIO_PRODUCT_UNINSTALL_KEY}"
		StrCpy $PreviousLocation "$Got_ESLDIR\esl-studio"
		StrCpy $PreviousVersion $Got_ESL_ESLStudio_Version
	${EndIf}

	ReadRegStr $UninstallStr HKLM "$Product_Uninstall_Key" "UninstallString"

	${If} $UninstallStr != ""
		StrCpy $UninstallCmd "$UninstallStr /S _?=$PreviousLocation"
	${EndIf}

	ClearErrors
	${If} $UninstallCmd != ""
		DetailPrint "Uninstalling previous installation $DoInstallInESL ${PRODUCT_NAME}-$PreviousVersion"
		${If} $Trace != ""
			MessageBox MB_OK "-UninstallPreviousInstallation Uninstalling $DoInstallInESL ${PRODUCT_NAME}-$PreviousVersion$\n\
from $PreviousLocation$\n\
UninstallCmd=$UninstallCmd$\n\
"
		${EndIf}
		ExecWait $UninstallCmd
		##Sleep 200					# Needs a bit of Sleep if use same directory (else may skip files).
	${EndIf}
	; If uninstall was not successful, do not continue.
	; This happens for example if the user cancels the uninstaller.
	${If} ${Errors}
		MessageBox MB_OK|MB_ICONSTOP "Problem uninstalling previous version" /SD IDOK
		Abort
	${ElseIf} $UninstallStr != ""
		${IfNot} ${FileExists} $UninstallStr 	# Probably was got quoted from registry
			StrCpy $0 $UninstallStr 1
			${If} $0 == '"'
				StrCpy $0 $UninstallStr -1 1	# Trim first (quote) and last char
				${If} ${FileExists} $0
					StrCpy $UninstallStr $0		# Use this for delete
				${EndIf}
			${EndIf}
		${EndIf}
		Delete $UninstallStr
	${EndIf}
	${If} $DoInstallInESL != ""
		# In case there was no uninstaller - remove the esl-studio subdirectory.
		RMDir /r "$Got_ESLDIR\esl-studio" # does nothing if already gone
	${ElseIf} $PreviousLocation != $INSTDIR
		RMDir $PreviousLocation # if empty
	${EndIf}
	${If} $Trace != ""
		MessageBox MB_OK "<UninstallPreviousInstallation Uninstalled $DoInstallInESL ${PRODUCT_NAME}-$PreviousVersion"
	${EndIf}
FunctionEnd

Function OpenReadMe
	# The MUI2 FinishPage.ShowReadme (Finish.nsh) does ExecShell open "${MUI_FINISHPAGE_SHOWREADME}"
	# But on Windows 11 this does not work if the user does not have admin privileges.
	# Instead we explicitly invoke Notepad.
	# Note: It seems we can't use MUI_FINISHPAGE_SHOWREADME directly so use our own README_FILE.
	StrCpy $0 ${README_FILE}
	${If} $DoInstallInESL != ""
		StrCpy $0 "$Got_ESLDIR\esl-studio\docs\readme.txt"
	${EndIf}
	Exec '"$SYSDIR\notepad.exe" $0'
FunctionEnd

;--------------------------------
; Sections
;--------------------------------

Section "${PRODUCT_NAME} files" InstallFiles
#	DetailPrint ">InstallFiles"
##	MessageBox MB_OK ">InstallFiles $DoInstallInESL"
	SectionIn RO	# required component

	Call UninstallPreviousInstallation

	${If} $DoInstallInESL != ""
		RMDir /r "$Got_ESLDIR\esl-studio"
		; Sleep 200					# Do we need this?.
		SetOutPath "$Got_ESLDIR\esl-studio"
	${Else}
		SetOutPath "$INSTDIR"
	${EndIf}
	File /r "${SRC}\bin"
	File /r "${SRC}\docs"
#	DetailPrint "<InstallFiles"
SectionEnd

Section "ESL-Studio examples files" InstallESLStudioExamplesFiles
#	DetailPrint ">InstallESLStudioExamplesFiles"
##	MessageBox MB_OK ">InstallESLStudioExamplesFiles $DoInstallInESL"
	${If} $Par_Examples != "EXCLUDE"
		${If} $DoInstallInESL != ""
			SetOutPath "$Got_ESLDIR\esl-studio"
		${Else}
			SetOutPath "$INSTDIR"
		${EndIf}
		File /r "${SRC}\examples"
	${EndIf}
#	DetailPrint "<InstallESLStudioExamplesFiles"
SectionEnd

Section un.InstallFiles ; Doing solo (standalone) uninstall
#	DetailPrint ">un.InstallFiles"
	${If} $Trace != ""
		MessageBox MB_OK ">un.InstallFiles DoUninstallInESL=$DoUninstallInESL$\n\
INSTDIR=$INSTDIR$\n\
"
	${EndIf}
	# Whether ${If} $DoUninstallInESL != "" or not - INSTDIR is set where the installer is
	RMDir /r "$INSTDIR\bin"
	RMDir /r "$INSTDIR\docs"
	RMDir /r "$INSTDIR\examples"
#	DetailPrint "<un.InstallFiles"
SectionEnd

Section -SetFileAssociations
#	DetailPrint ">SetFileAssociations"
	${If} $Trace != ""
		MessageBox MB_OK ">SetFileAssociations DoInstallInESL=$DoInstallInESL$\n\
Got_ESL=$Got_ESL$\n\
Got_ESLDIR=$Got_ESLDIR$\n\
"
	${EndIf}
	WriteRegStr HKCR ".eslstudio" "" "${ESLSTUDIOFILE}"
	${If} $DoInstallInESL == "" ; Doing solo (standalone)
		WriteRegStr HKCR "${ESLSTUDIOFILE}" "" "${ESLSTUDIO_SOLO_FILE_ASSOCIATION}"
		WriteRegStr HKCR "${ESLSTUDIOFILE}\DefaultIcon" "" "$INSTDIR\bin\esl_studio.exe,0" # have to use icon 0
		WriteRegStr HKCR "${ESLSTUDIOFILE}\shell\open\command" "" '"$INSTDIR\bin\esl_studio.exe" "%1"'
	${Else} ; Doing InstallInESL - set these (in case had not had a previous ESL-Studio component)
		WriteRegStr HKCR "${ESLSTUDIOFILE}" "" "${ESL_ESLSTUDIO_FILE_ASSOCIATION}"
		WriteRegStr HKCR "${ESLSTUDIOFILE}\DefaultIcon" "" "$Got_ESLDIR\esl-studio\bin\esl_studio.exe,0" # have to use icon 0
		WriteRegStr HKCR "${ESLSTUDIOFILE}\shell\open\command" "" '"$Got_ESLDIR\esl-studio\bin\esl_studio.exe" "%1"'
	${EndIf}
#	DetailPrint "<SetFileAssociations"
SectionEnd

Section un.SetFileAssociations
	DetailPrint "Setting file associations"
	ReadRegStr $Current_File_Association HKCR "${ESLSTUDIOFILE}" ""
	${If} $Trace != ""
		MessageBox MB_OK ">un.SetFileAssociations DoUninstallInESL=$DoUninstallInESL$\n\
Current_File_Association=$Current_File_Association$\n\
"
	${EndIf}
	${If} $DoUninstallInESL == "" ; Doing solo (standalone)
		${If} $Current_File_Association == "${ESLSTUDIO_SOLO_FILE_ASSOCIATION}" ; Last ESL-Studio install was for this (solo) - not ESL component
			# See if should reassign .eslstudio file association to an ESL ESL-Studio component
			${If} $Got_ESL != ""
			${AndIf} $Got_ESL_ESLStudio_Version != "" ; Reinstate the file association to the ESL's ESL-Studio
				WriteRegStr HKCR "${ESLSTUDIOFILE}" "" "${ESL_ESLSTUDIO_FILE_ASSOCIATION}"
				WriteRegStr HKCR "${ESLSTUDIOFILE}\DefaultIcon" "" "$Got_ESLDIR\esl-studio\bin\esl_studio.exe,0" # have to use icon 0
				WriteRegStr HKCR "${ESLSTUDIOFILE}\shell\open\command" "" '"$Got_ESLDIR\esl-studio\bin\esl_studio.exe" "%1"'
			${Else} ; Remove the file association
				DeleteRegKey HKCR "${ESLSTUDIOFILE}"
				DeleteRegKey HKCR ".eslstudio"
			${EndIf}
		# Else wasn't associated for this - leave it be.
		${EndIf}
	${Else}	; Doing UninstallInESL
		${If} $Current_File_Association == "${ESL_ESLSTUDIO_FILE_ASSOCIATION}" ; Last ESL-Studio install was for this not ESL component - not SOLO
		# See if should reassign .eslstudio file association to an ESL-Studio SOLO component
			${If} $Got_ESLStudio_Solo_Installed != ""
				WriteRegStr HKCR "${ESLSTUDIOFILE}" "" "${ESLSTUDIO_SOLO_FILE_ASSOCIATION}"
				WriteRegStr HKCR "${ESLSTUDIOFILE}\DefaultIcon" "" "$Got_ESLStudio_Solo_InstallLocation\bin\esl_studio.exe,0" # have to use icon 0
				WriteRegStr HKCR "${ESLSTUDIOFILE}\shell\open\command" "" '"$Got_ESLStudio_Solo_InstallLocation\bin\esl_studio.exe" "%1"'
			${Else} ; Remove the file association
				DeleteRegKey HKCR "${ESLSTUDIOFILE}"
				DeleteRegKey HKCR ".eslstudio"
			${EndIf}
		# Else wasn't associated for this - leave it be.
		${EndIf}
	${EndIf}
#	DetailPrint "<un.SetFileAssociations"
SectionEnd

Section -SetStartMenu		# After Install
	${If} $Trace != ""
		MessageBox MB_OK ">SetStartMenu DoInstallInESL=$DoInstallInESL$\n\
Got_ESL=$Got_ESL$\n\
Got_ESLDIR=$Got_ESLDIR$\n\
Got_ESL_StartMenuFolder=$Got_ESL_StartMenuFolder$\n\
"
	${EndIf}
	${If} $DoInstallInESL == "" ; Doing solo (standalone)
		DetailPrint "Setting start menu folder $StartMenuFolder"
		!insertmacro MUI_STARTMENU_WRITE_BEGIN Application
			CreateDirectory "$SMPROGRAMS\$StartMenuFolder"
			CreateShortCut "$SMPROGRAMS\$StartMenuFolder\${ESLSTUDIO_SOLO_LINK_NAME}.lnk" "$INSTDIR\bin\esl_studio.exe"
			CreateShortCut "$SMPROGRAMS\$StartMenuFolder\${ESLSTUDIO_SOLO_UNINSTALL_LINK_NAME}.lnk" "$INSTDIR\${ESLSTUDIO_SOLO_UNINSTALL_EXE}.exe"
		!insertmacro MUI_STARTMENU_WRITE_END
	${Else} ; Doing InstallInESL
		DetailPrint "Adding to start menu folder $Got_ESL_StartMenuFolder"
		!define MUI_STARTMENUPAGE_DEFAULTFOLDER "$Got_ESL_StartMenuFolder"
		!define MUI_STARTMENUPAGE_NODISABLE
		## Would like to keep set to disable the short-cuts and then remove the checkbox MUI_STARTMENUPAGE_NODISABLE
		CreateShortCut "$SMPROGRAMS\$Got_ESL_StartMenuFolder\${ESL_ESLSTUDIO_LINK_NAME}.lnk" "$Got_ESLDIR\esl-studio\bin\esl_studio.exe"
	${EndIf}
#	DetailPrint "<SetStartMenu"
SectionEnd

Section un.SetStartMenu ; WAS Doing solo (standalone) uninstall
#	DetailPrint ">un.SetStartMenu"
	!insertmacro MUI_STARTMENU_GETFOLDER Application $StartMenuFolder
	${If} $Trace != ""
		MessageBox MB_OK ">un.SetStartMenu DoUninstallInESL=$DoUninstallInESL$\n\
Got_ESL=$Got_ESL$\n\
Got_ESL_StartMenuFolder=$Got_ESL_StartMenuFolder$\n\
StartMenuFolder=$StartMenuFolder$\n\
Got_ESLStudio_Solo_StartMenuFolder=$Got_ESLStudio_Solo_StartMenuFolder$\n\
"
	${EndIf}
	${If} $DoUninstallInESL == "" ; Doing solo (standalone)
		Delete "$SMPROGRAMS\$StartMenuFolder\${ESLSTUDIO_SOLO_UNINSTALL_LINK_NAME}.lnk"
		Delete "$SMPROGRAMS\$StartMenuFolder\${ESLSTUDIO_SOLO_LINK_NAME}.lnk"
		RMDir "$SMPROGRAMS\$StartMenuFolder"
	${Else}
		Delete "$SMPROGRAMS\$Got_ESL_StartMenuFolder\${ESL_ESLSTUDIO_LINK_NAME}.lnk"
	${EndIf}
#	DetailPrint "<un.SetStartMenu"
SectionEnd

Section -SetInstaller
	${If} $Trace != ""
		MessageBox MB_OK ">SetInstaller DoInstallInESL=$DoInstallInESL$\n\
Got_ESL=$Got_ESL$\n\
Got_ESLDIR=$Got_ESLDIR$\n\
INSTDIR=$INSTDIR$\n\
"
	${EndIf}
	ClearErrors
	# Set the Windows Uninstaller info.
	${If} $DoInstallInESL == "" ; Doing solo (standalone)
		StrCpy $Product_Uninstall_Key "${ESLSTUDIO_SOLO_PRODUCT_UNINSTALL_KEY}"
		StrCpy $Uninstall_Name "${ESLSTUDIO_SOLO_PRODUCT_UNINSTALL_NAME}"
		StrCpy $Uninstall_Exe "${ESLSTUDIO_SOLO_UNINSTALL_EXE}"
		StrCpy $Uninstall_Location "$INSTDIR"
	${Else}
		StrCpy $Product_Uninstall_Key "${ESL_ESLSTUDIO_PRODUCT_UNINSTALL_KEY}"
		StrCpy $Uninstall_Name "${ESL_ESLSTUDIO_PRODUCT_UNINSTALL_NAME}"
		StrCpy $Uninstall_Exe "${ESL_ESLSTUDIO_UNINSTALL_EXE}"
		StrCpy $Uninstall_Location "$Got_ESLDIR\esl-studio"
	${EndIf}
	DetailPrint "Setting Windows Uninstaller information in $Product_Uninstall_Key"
	${If} $Trace != ""
		MessageBox MB_OK "-SetInstaller key=$Product_Uninstall_Key$\n\
Uninstall_Name=$Uninstall_Name$\n\
Uninstall_Exe=$Uninstall_Exe$\n\
Uninstall_Location=$Uninstall_Location$\n\
"
	${EndIf}
	WriteRegStr HKLM "$Product_Uninstall_Key" "DisplayName" "$Uninstall_Name"
	WriteRegStr HKLM "$Product_Uninstall_Key" "UninstallString" "$\"$Uninstall_Location\$Uninstall_Exe.exe$\""
	WriteRegStr HKLM "$Product_Uninstall_Key" "InstallLocation" "$Uninstall_Location"
	WriteRegStr HKLM "$Product_Uninstall_Key" "DisplayIcon" "$Uninstall_Location\$Uninstall_Exe.exe"
	WriteRegStr HKLM "$Product_Uninstall_Key" "DisplayVersion" "${PRODUCT_VERSION}"
	WriteRegStr HKLM "$Product_Uninstall_Key" "URLInfoAbout" "${PRODUCT_WEB_SITE}"
	WriteRegStr HKLM "$Product_Uninstall_Key" "HelpLink" "${PRODUCT_WEB_SITE}"
	WriteRegStr HKLM "$Product_Uninstall_Key" "URLInfoAbout" "${PRODUCT_WEB_SITE}"
	WriteRegStr HKLM "$Product_Uninstall_Key" "Publisher" "${PRODUCT_PUBLISHER}"
	WriteRegStr HKLM "$Product_Uninstall_Key" "Comments" "${PRODUCT_DESCRIPTION}"
	WriteRegStr HKLM "$Product_Uninstall_Key" "Contact" "${PRODUCT_CONTACT}"
	WriteRegStr HKLM "$Product_Uninstall_Key" "InstallSource" "$EXEDIR\"
	WriteRegStr HKLM "$Product_Uninstall_Key" "VersionMajor"  "${PRODUCT_VERSION_MAJOR}"
	WriteRegStr HKLM "$Product_Uninstall_Key" "VersionMinor" "${PRODUCT_VERSION_MINOR}"
	WriteRegDWORD HKLM "$Product_Uninstall_Key" "NoModify" "1"
	WriteRegDWORD HKLM "$Product_Uninstall_Key" "NoRepair" "1"

	${GetSize} "$INSTDIR" "/S=0K" $0 $1 $2
	IntFmt $0 "0x%08X" $0
	WriteRegDWORD HKLM "$0" "EstimatedSize" "$0"
	DetailPrint "Finished setting Windows Uninstaller information in $Product_Uninstall_Key"
SectionEnd

Section un.SetInstaller
#	DetailPrint ">un.SetInstaller"
	${If} $Trace != ""
		MessageBox MB_OK ">un.SetInstaller DoUninstallInESL=$DoUninstallInESL"
	${EndIf}
	${If} $DoUninstallInESL == "" ; Doing solo (standalone)
		StrCpy $Product_Uninstall_Key "${ESLSTUDIO_SOLO_PRODUCT_UNINSTALL_KEY}"
	${Else}
		StrCpy $Product_Uninstall_Key "${ESL_ESLSTUDIO_PRODUCT_UNINSTALL_KEY}"
	${EndIf}
	DeleteRegKey HKLM "$Product_Uninstall_Key"
#	DetailPrint "<un.SetInstaller"
SectionEnd

Section -FinaliseInstallation
	DetailPrint "Setting the Software Product Installation information"
	${GetTime} "" "L" $0 $1 $2 $3 $4 $5 $6
	#StrCpy $DateTime "$0/$1/$2 $4:$5:$6"	# UK style
	StrCpy $DateTime "$2-$1-$0 $4:$5:$6"	# ISO date style
	ClearErrors
	${If} $DoInstallInESL == "" ; Doing solo (standalone)
		WriteRegStr HKLM "SOFTWARE\${PRODUCT_PUBLISHER}\${PRODUCT_NAME}" "Installed" "$DateTime"
		WriteRegStr HKLM "SOFTWARE\${PRODUCT_PUBLISHER}\${PRODUCT_NAME}" "Version" "${PRODUCT_VERSION}"
		WriteUninstaller "$INSTDIR\${ESLSTUDIO_SOLO_UNINSTALL_EXE}.exe" #/NOUNLOAD
	${Else} ; Update the ESL-Studio installation info in the ESL
		${If} $Got_ESL_in_ISIM == ""
			WriteRegStr HKLM "SOFTWARE\${PRODUCT_PUBLISHER}\$Got_ESL" "ESL-Studio-Installed" "$DateTime"
			WriteRegStr HKLM "SOFTWARE\${PRODUCT_PUBLISHER}\$Got_ESL" "ESL-Studio-Version" "${PRODUCT_VERSION}"
		${Else}
			WriteRegStr HKLM "SOFTWARE\${ISIM_PRODUCT_PUBLISHER}\$Got_ESL" "ESL-Studio-Installed" "$DateTime"
			WriteRegStr HKLM "SOFTWARE\${ISIM_PRODUCT_PUBLISHER}\$Got_ESL" "ESL-Studio-Version" "${PRODUCT_VERSION}"
		${EndIf}
		WriteUninstaller "$Got_ESLDIR\esl-studio\${ESL_ESLSTUDIO_UNINSTALL_EXE}.exe" #/NOUNLOAD # - now do for ESL installation too
	${EndIf}
#	DetailPrint "<-FinaliseInstallation"
SectionEnd

Section Uninstall
#	DetailPrint ">Uninstall"
	${If} $Trace != ""
		MessageBox MB_OK ">Uninstall DoUninstallInESL=$DoUninstallInESL$\n\
INSTDIR=$INSTDIR$\n\
"
	${EndIf}
	${If} $DoUninstallInESL == "" ; Doing solo (standalone)
		Delete $INSTDIR\${ESLSTUDIO_SOLO_UNINSTALL_EXE}.exe
		RMDir "$INSTDIR" # if empty
		# Could we check if $INSTDIR is of form [Program Files?]\ESL Software\x and only then do line below
		RMDir "$INSTDIR\..\..\${PROGRAM_FILES_ROOT}" # if empty
		DeleteRegKey HKLM "SOFTWARE\${PRODUCT_PUBLISHER}\${PRODUCT_NAME}"
		DeleteRegKey /ifempty HKLM "SOFTWARE\${PRODUCT_PUBLISHER}"
	${Else}
		${If} $Got_ESL_in_ISIM == ""
			DeleteRegValue HKLM "SOFTWARE\${PRODUCT_PUBLISHER}\$Got_ESL" "ESL-Studio-Installed"
			DeleteRegValue HKLM "SOFTWARE\${PRODUCT_PUBLISHER}\$Got_ESL" "ESL-Studio-Version"
		${Else}
			DeleteRegValue HKLM "SOFTWARE\${ISIM_PRODUCT_PUBLISHER}\$Got_ESL" "ESL-Studio-Installed"
			DeleteRegValue HKLM "SOFTWARE\${ISIM_PRODUCT_PUBLISHER}\$Got_ESL" "ESL-Studio-Version"
		${EndIf}
		Delete $INSTDIR\ESL-Studio.exe							# The incorporated installer (if present)
		Delete $INSTDIR\${ESL_ESLSTUDIO_UNINSTALL_EXE}.exe		# The generated uninstaller
		RMDir "$INSTDIR" # if empty
		RMDir "$INSTDIR\.." # if empty
	${EndIf}
#	DetailPrint "<Uninstall"
SectionEnd

;--------------------------------
; Descriptions (after sections)
;--------------------------------

LangString DESC_InstallFiles ${LANG_ENGLISH} "Required program files."
LangString DESC_InstallESLStudioExamplesFiles ${LANG_ENGLISH} "Install the ESL-Studio Examples files."

!insertmacro MUI_FUNCTION_DESCRIPTION_BEGIN
!insertmacro MUI_DESCRIPTION_TEXT ${InstallFiles} $(DESC_InstallFiles)
!insertmacro MUI_DESCRIPTION_TEXT ${InstallESLStudioExamplesFiles} $(DESC_InstallESLStudioExamplesFiles)
!insertmacro MUI_FUNCTION_DESCRIPTION_END
