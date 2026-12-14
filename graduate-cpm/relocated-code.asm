;-----------------------------------
; Produced using: z80-disassembler.py v0.95.1 - A Smart Z80 reverse assembler
; Visit https://github.com/cormacj/z80-smart-disassembler for updates and to report issues
;
; Command line used: z80-disassembler.py -o relocated-code.asm --labels amstrad-labels.txt -l 0x1059 -s $ -t relocated_code.txt relocated_code.bin 
;-----------------------------------

; Define labels for external calls
ESC             equ 0x1b
CPM_BDOS        equ 0x5
KM_SET_EXPAND   equ 0xbb0f
KM_SET_SHIFT    equ 0xbb2d
MC_SEND_PRINTER equ 0xbd31
TXT_SET_PEN     equ 0xbb90
TXT_SET_PAPER   equ 0xbb96
SCR_SET_INK     equ 0xbc32
SCR_SET_BORDER  equ 0xbc38



    org 0x1059

;--------------------------------------
BUILTIN_COMMANDS:                     ; XREF: 0x11C5 
    DEFB "DIR TYPE ERASE RENAME SHOW DIRSYS USER 24LINE 25LINE AMSDOS BUILTIN BORDER CAT CKEY CLS DATE DETAILS EXPAND HOME INK INVERSE KDS LANGUAGE LPRINT MODE NKEY NORMAL PALETTE PAPER PEN ROMCAT SETLST SET24X80 SIGNON SKEY WAIT ", 0x00  ;0x1059:   0x1059 to 0x1138
;--------------------------------------
C_1136:                               ; XREF: 0x1134 
    LD (HL),L                         ;0x1136:   75  "u" 
    LD B,0xf4                         ;0x1137:   06 f4  ".."  
    LD B,0x83                         ;0x1139:   06 83  ".."  
    RLA                               ;0x113b:   17  "." 
    OR D                              ;0x113c:   b2  "." 
    RLA                               ;0x113d:   17  "." 
;--------------------------------------
C_113E:                               ; XREF: 0x10EE 
    LD C,0x16                         ;0x113e:   0e 16  ".."  
    LD A,L                            ;0x1140:   7d  "}" 
    LD B,0x7e                         ;0x1141:   06 7e  ".~"  
;--------------------------------------
C_1143:                               ; XREF: 0x10F3 
    LD DE,ASK_FOR_MODE                ;0x1143:   11 81 12  "..."  
    LD (HL),D                         ;0x1146:   72  "r" 
    LD (DE),A                         ;0x1147:   12  "." 
;--------------------------------------
C_1148:                               ; XREF: 0x114F 
    LD C,(HL)                         ;0x1148:   4e  "N" 
    INC D                             ;0x1149:   14  "." 
    CP A                              ;0x114a:   bf  "." 
    LD DE,BORDER_CMD                  ;0x114b:   11 34 14  ".4."  
    DEC C                             ;0x114e:   0d  "." 
    JR C_1148                         ;0x114f:   18 f7  ".." 
    LD DE,CLS_CMD                     ;0x1151:   11 00 13  "..."  
;--------------------------------------
C_1154:                               ; XREF: 0x1102 
    AND (HL)                          ;0x1154:   a6  "." 
    DEC DE                            ;0x1155:   1b  "." 
    RET nc                            ;0x1156:   d0  "." 
    ADD HL,DE                         ;0x1157:   19  "." 
    SUB D                             ;0x1158:   92  "." 
    INC D                             ;0x1159:   14  "." 
;--------------------------------------
C_115A:                               ; XREF: 0x1108 
    RST 0x30                          ;0x115a:   f7  "." 
    LD (DE),A                         ;0x115b:   12  "." 
    ADD A,H                           ;0x115c:   84  "." 
    INC DE                            ;0x115d:   13  "." 
    DEC BC                            ;0x115e:   0b  "." 
    INC DE                            ;0x115f:   13  "." 
;--------------------------------------
C_1160:                               ; XREF: 0x110C 
    LD (0xd315),A                     ;0x1160:   32 15 d3  "2.."  
    LD (DE),A                         ;0x1163:   12  "." 
    SBC A,C                           ;0x1164:   99  "." 
    DEC D                             ;0x1165:   15  "." 
    ADD A,A                           ;0x1166:   87  "." 
    LD (DE),A                         ;0x1167:   12  "." 
;--------------------------------------
C_1168:                               ; XREF: 0x1113 
    JP p,S_1411                       ;0x1168:   f2 11 14  "..." 
    INC DE                            ;0x116b:   13  "." 
    JR z, $+21                        ;0x116c:   28 13  "(." 
    RST 0x30                          ;0x116e:   f7  "." 
;--------------------------------------
C_116F:                               ; XREF: 0x111A 
    INC DE                            ;0x116f:   13  "." 
    RST 8                             ;0x1170:   cf  "." 
;--------------------------------------
RST8_DATA_1171:                       ; XREF: 
    DEFB 0x13                         ;0x1171:   0x13
    DEFB 0xc4                         ;0x1172:   ('D') + 0x80
    JR nz, $+108                      ;0x1173:   20 6a  " j" 
    INC D                             ;0x1175:   14  "." 
    LD D,H                            ;0x1176:   54  "T" 
;--------------------------------------
C_1177:                               ; XREF: 0x1179 
    LD (DE),A                         ;0x1177:   12  "." 
;--------------------------------------
C_1178:                               ; XREF: 0x1123 
    DEC HL                            ;0x1178:   2b  "+" 
    JR nz,C_1177                      ;0x1179:   20 fc  " ." 
    LD DE,C_11E9                      ;0x117b:   11 e9 11  "..."  
    LD A,0x10                         ;0x117e:   3e 10  ">."  
    LD (0xc86),A                      ;0x1180:   32 86 0c  "2.."  
    LD DE,USER_PROMPT                 ;0x1183:   11 90 11  "..."   - References: "User No.(0-15) :"
    CALL 0x7ab                        ;0x1186:   cd ab 07  "..." 
    CALL 0xc52                        ;0x1189:   cd 52 0c  ".R." 
    RET z                             ;0x118c:   c8  "." 
    JP 0x61a                          ;0x118d:   c3 1a 06  "..." 
;--------------------------------------
USER_PROMPT:                          ; XREF: 0x1183 
    DEFB "User No.(0-15) :", 0x24     ;0x1190:   0x1190 to 0x11a3
;--------------------------------------
BUILTIN_MSG:                          ; XREF: 0x11BF 
    DEFB "   Built in Commands are :-", 0x0d  ;0x11a1:   0x11a1 to 0x11bf
    DEFB 0xa                          ;0x11bd:   0xa
    DEFB 0x24                         ;0x11be:   
;--------------------------------------
BUILTIN_CMD:                          ; XREF: 
; This is the BUILTIN command
    LD DE,BUILTIN_MSG                 ;0x11bf:   11 a1 11  "..."   - References: "   Built in Commands are :-"
    CALL SUB_PRINT                    ;0x11c2:   cd 75 12  ".u." 
    LD HL,BUILTIN_COMMANDS            ;0x11c5:   21 59 10  "!Y."   - References: "DIR TYPE ERASE RENAME SHOW DIRSYS USER 24LINE 25LINE AMSDOS BUILTIN BORDER CAT CKEY CLS DATE DETAILS EXPAND HOME INK INVERSE KDS LANGUAGE LPRINT MODE NKEY NORMAL PALETTE PAPER PEN ROMCAT SETLST SET24X80 SIGNON SKEY WAIT "
;--------------------------------------
C_11C8:                               ; XREF: 0x1199 
    LD B,9                            ;0x11c8:   06 09  ".."  
;--------------------------------------
C_11CA:                               ; XREF: 0x11D4 
    LD A,(HL)                         ;0x11ca:   7e  "~" 
    CP 0x20                           ;0x11cb:   fe 20  ". " 
    JR z,C_11D6                       ;0x11cd:   28 07  "(." 
    DEC B                             ;0x11cf:   05  "." 
    INC HL                            ;0x11d0:   23  "#" 
    CALL 0xca6                        ;0x11d1:   cd a6 0c  "..." 
    JR C_11CA                         ;0x11d4:   18 f4  ".." 
;--------------------------------------
C_11D6:                               ; XREF: 0x11CD 
    INC HL                            ;0x11d6:   23  "#" 
    LD A,(HL)                         ;0x11d7:   7e  "~" 
    CP 0                              ;0x11d8:   fe 00  ".." 
;--------------------------------------
C_11DA:                               ; XREF: 0x119E 
    JP z,0xc09                        ;0x11da:   ca 09 0c  "..." 
    LD A,0x2c                         ;0x11dd:   3e 2c  ">,"  
    CALL 0xca6                        ;0x11df:   cd a6 0c  "..." 
;--------------------------------------
C_11E2:                               ; XREF: 0x11E5 
    CALL 0xca4                        ;0x11e2:   cd a4 0c  "..." 
    DJNZ C_11E2                       ;0x11e5:   10 fb  ".." 
;--------------------------------------
C_11E7:                               ; XREF: 0x11A3 
    JR C_11C8                         ;0x11e7:   18 df  ".." 
;--------------------------------------
C_11E9:                               ; XREF: 0x117B 
    LD DE,0xd26                       ;0x11e9:   11 26 0d  ".&."  
    CALL 0x941                        ;0x11ec:   cd 41 09  ".A." 
    JP 0xc09                          ;0x11ef:   c3 09 0c  "..." 
    LD HL,0xbb27                      ;0x11f2:   21 27 bb  "!'."  
;--------------------------------------
C_11F5:                               ; XREF: 0x11B9 
    JR C_11FF                         ;0x11f5:   18 08  ".." 
    LD HL,0xbb33                      ;0x11f7:   21 33 bb  "!3."  
    JR C_11FF                         ;0x11fa:   18 03  ".." 
    LD HL,KM_SET_SHIFT                ;0x11fc:   21 2d bb  "!-."  
;--------------------------------------
C_11FF:                               ; XREF: 0x11F5 
    LD (FIRMWARE_ROUTINE_ADDR),HL     ;0x11ff:   22 51 12  ""Q."  
    LD A,0x50                         ;0x1202:   3e 50  ">P"  
    LD (0xc86),A                      ;0x1204:   32 86 0c  "2.."  
    LD DE,KEY_PROMPT                  ;0x1207:   11 24 12  ".$."   - References: "Key No.(0-79),Char(0-254) :"
    CALL 0x7ab                        ;0x120a:   cd ab 07  "..." 
    CALL 0xc52                        ;0x120d:   cd 52 0c  ".R." 
    RET z                             ;0x1210:   c8  "." 
    LD (TMP_BYTE_STORE),A             ;0x1211:   32 ad 13  "2.."  
;--------------------------------------
C_1214:                               ; XREF: 0x11A9 
    LD A,0xff                         ;0x1214:   3e ff  ">."  
    LD (0xc86),A                      ;0x1216:   32 86 0c  "2.."  
    CALL 0xc52                        ;0x1219:   cd 52 0c  ".R." 
    RET z                             ;0x121c:   c8  "." 
    LD B,A                            ;0x121d:   47  "G" 
    LD A,(TMP_BYTE_STORE)             ;0x121e:   3a ad 13  ":.."  
    JP SETUP_USERF                    ;0x1221:   c3 40 12  ".@." 
;--------------------------------------
KEY_PROMPT:                           ; XREF: 0x1207 
    DEFB "Key No.(0-79),Char(0-254) :", 0x24  ;0x1224:   0x1224 to 0x1242
;--------------------------------------
SETUP_USERF:                          ; XREF: 0x1221 
; addr 0x1 is WARM BOOT. Adding 0x57 gets us to USERF. On the CPC6128 USERF is used for calling the firmware and extended BIOS routines in bank 0. This routine self-modifies the call at 0x124e for this. The two bytes after this are the actual AMSDOS bios entry locations - see XREFs. (Nasty, hack, hate it 1/10)
    PUSH HL                           ;0x1240:   e5  "." 
    PUSH DE                           ;0x1241:   d5  "." 
    LD HL,(0x1)                       ;0x1242:   2a 01 00  "*.."  
    LD DE,0x57                        ;0x1245:   11 57 00  ".W."  
    ADD HL,DE                         ;0x1248:   19  "." 
    LD (0x124f),HL                    ;0x1249:   22 4f 12  ""O."  
    POP DE                            ;0x124c:   d1  "." 
    POP HL                            ;0x124d:   e1  "." 
;--------------------------------------
:                                     ; XREF: 
; This call is modified by the LD (0x124f),HL operand just above.
    CALL 0x0                          ;0x124e:   cd 00 00  "..." 
;--------------------------------------
FIRMWARE_ROUTINE_ADDR:                ; XREF: 0x1446 0x1387 0x13D2 0x1495 0x13FA 0x11FF 
    DEFB 0x0                          ;0x1251:   0x0
    DEFB 0x0                          ;0x1252:   0x0
;--------------------------------------
C_1253:                               ; XREF: 
    RET                               ;0x1253:   c9  "." 
;--------------------------------------
MODE_CMD:                             ; XREF: 
    CALL CHECK_FOR_OFF_MAYBE           ;0x1254:   cd e9 15  "..." 
    LD A,C                            ;0x1257:   79  "y" 
    CP 1                              ;0x1258:   fe 01  ".." 
    JP nz,DO_DISABLE_25_LINE           ;0x125a:   c2 62 12  ".b." 
    CALL ASK_FOR_MODE                 ;0x125d:   cd 81 12  "..." 
    JR C_1265                         ;0x1260:   18 03  ".." 
;--------------------------------------
DO_DISABLE_25_LINE:                   ; XREF: 0x125A 
    CALL C_1272                       ;0x1262:   cd 72 12  ".r." 
;--------------------------------------
C_1265:                               ; XREF: 0x1260 
    LD DE,SET_SCREEN_MODE_STR         ;0x1265:   11 6e 12  ".n."  
;--------------------------------------
C_1268:                               ; XREF: 0x1236 
    CALL SUB_PRINT                    ;0x1268:   cd 75 12  ".u." 
    JP CALL_SCR_GET_MODE              ;0x126b:   c3 bb 12  "..." 
;--------------------------------------
SET_SCREEN_MODE_STR:                  ; XREF: 0x1265 
; This is ESC 3 <mode> — Set screen mode (CHR$(32) = Mode 0, CHR$(33) = Mode 1, CHR$(34) = Mode 2).
    DEFB 0x1b                         ;0x126e:   0x1b
    DEFB 0x33                         ;0x126f:   
    DEFB 0x22                         ;0x1270:   
    DEFB 0x24                         ;0x1271:   "$"
;--------------------------------------
C_1272:                               ; XREF: 0x1262 
    LD DE,DISABLE_25_LINE             ;0x1272:   11 7b 12  ".{."  
;--------------------------------------
SUB_PRINT:                            ; XREF: 0x11C2 
    LD C,9                            ;0x1275:   0e 09  ".."  
;--------------------------------------
C_1277:                               ; XREF: 0x1227 
    CALL CPM_BDOS                     ;0x1277:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    RET                               ;0x127a:   c9  "." 
;--------------------------------------
DISABLE_25_LINE:                      ; XREF: 
; ESC 0 — Disable the 25th status line (CP/M Plus).
    DEFB 0x1b                         ;0x127b:   0x1b
    DEFB 0x30                         ;0x127c:   
    INC H                             ;0x127d:   24  "$" 
;--------------------------------------
ENABLE_25_LINE:                       ; XREF: 
; ESC 1 — Enable the 25th status line (CP/M Plus).
    DEFB 0x1b                         ;0x127e:   0x1b
    DEFB 0x31                         ;0x127f:   "1"
    INC H                             ;0x1280:   24  "$" 
;--------------------------------------
ASK_FOR_MODE:                         ; XREF: 0x1143 
    LD DE,ENABLE_25_LINE              ;0x1281:   11 7e 12  ".~."  
    JP SUB_PRINT                      ;0x1284:   c3 75 12  ".u." 
    LD A,3                            ;0x1287:   3e 03  ">."  
    LD (0xc86),A                      ;0x1289:   32 86 0c  "2.."  
    LD DE,MODE_PROMPT                 ;0x128c:   11 ab 12  "..."   - References: "Mode No.(0-2) :"
    LD A,0x33                         ;0x128f:   3e 33  ">3"  
    LD (C_12A8),A                     ;0x1291:   32 a8 12  "2.."  
;--------------------------------------
C_1294:                               ; XREF: 0x12E0 
    CALL 0x7ab                        ;0x1294:   cd ab 07  "..." 
    CALL 0xc52                        ;0x1297:   cd 52 0c  ".R." 
    RET z                             ;0x129a:   c8  "." 
    LD (C_12A9),A                     ;0x129b:   32 a9 12  "2.."  
    LD DE,SET_MODE_AND_LANG           ;0x129e:   11 a7 12  "..."  
    CALL SUB_PRINT                    ;0x12a1:   cd 75 12  ".u." 
    JP CALL_SCR_GET_MODE              ;0x12a4:   c3 bb 12  "..." 
;--------------------------------------
SET_MODE_AND_LANG:                    ; XREF: 0x129E 
; This is ESC 3 <mode> — Set screen mode (CHR$(32) = Mode 0, CHR$(33) = Mode 1, CHR$(34) = Mode 2). Mode is set at 0x129B
    DEC DE                            ;0x12a7:   1b  "." 
;--------------------------------------
C_12A8:                               ; XREF: 0x1291 0x12DD 
    INC SP                            ;0x12a8:   33  "3" 
;--------------------------------------
C_12A9:                               ; XREF: 0x129B 
    NOP                               ;0x12a9:   00  "." 
    INC H                             ;0x12aa:   24  "$" 
;--------------------------------------
MODE_PROMPT:                          ; XREF: 0x128C 
    DEFB "Mode No.(0-2) :", 0x24      ;0x12ab:   0x12ab to 0x12bd
;--------------------------------------
CALL_SCR_GET_MODE:                    ; XREF: 0x126B 
    LD HL,(0x1)                       ;0x12bb:   2a 01 00  "*.."  
    LD DE,0x57                        ;0x12be:   11 57 00  ".W."  
    ADD HL,DE                         ;0x12c1:   19  "." 
    LD (0x12c6),HL                    ;0x12c2:   22 c6 12  "".."  
    CALL 0x0                          ;0x12c5:   cd 00 00  "..." 
;--------------------------------------
REF_SCR_GET_MODE:                     ; XREF: 
; 0xbc11 - Gets the current screen mode. Return values are complicated. Why it just can't be A=Mode, I'll never know.
    DEFB 0xbc11                       ;0x12c8:   
;--------------------------------------
:                                     ; XREF: 
    EXX                               ;0x12ca:   d9  "." 
    LD C,0x8c                         ;0x12cb:   0e 8c  ".."  
    OR C                              ;0x12cd:   b1  "." 
    LD C,A                            ;0x12ce:   4f  "O" 
    OUT (C),C                         ;0x12cf:   ed 49  ".I" 
    EXX                               ;0x12d1:   d9  "." 
    RET                               ;0x12d2:   c9  "." 
;--------------------------------------
LANGUAGE_CMD:                         ; XREF: 
    LD A,8                            ;0x12d3:   3e 08  ">."  
    LD (0xc86),A                      ;0x12d5:   32 86 0c  "2.."  
    LD DE,LANG_PROMPT                 ;0x12d8:   11 e3 12  "..."   - References: "Language No.(0-7) :"
    LD A,0x32                         ;0x12db:   3e 32  ">2"  
    LD (C_12A8),A                     ;0x12dd:   32 a8 12  "2.."  
    JP C_1294                         ;0x12e0:   c3 94 12  "..." 
;--------------------------------------
LANG_PROMPT:                          ; XREF: 0x12D8 0x12B4 
    DEFB "Language No.(0-7) :", 0x24  ;0x12e3:   0x12e3 to 0x12f9
;--------------------------------------
HOME_CMD:                             ; XREF: 
    LD DE,HOME_STRING                 ;0x12f7:   11 fd 12  "..."  
    JP SUB_PRINT                      ;0x12fa:   c3 75 12  ".u." 
;--------------------------------------
HOME_STRING:                          ; XREF: 0x12F7 
; Move cursor to 0,0.
    DEFB 0x1b                         ;0x12fd:   0x1b
    DEFB 0x48                         ;0x12fe:   "H"
;--------------------------------------
C_12FF:                               ; XREF: 0x12AF 
    INC H                             ;0x12ff:   24  "$" 
;--------------------------------------
CLS_CMD:                              ; XREF: 0x1151 
    LD DE,CLS_STRING                  ;0x1300:   11 06 13  "..."  
    JP SUB_PRINT                      ;0x1303:   c3 75 12  ".u." 
;--------------------------------------
CLS_STRING:                           ; XREF: 0x1300 
; Erase screen, Home Cursor, aka CLS
    DEFB 0x1b                         ;0x1306:   0x1b
    DEFB 0x45                         ;0x1307:   "E"
    DEFB 0x1b                         ;0x1308:   0x1b
    DEFB 0x48                         ;0x1309:   "H"
    DEFB 0x24                         ;0x130a:   "$"
;--------------------------------------
INVERSE_CMD:                          ; XREF: 
    LD DE,INVERSE_STRING              ;0x130b:   11 11 13  "..."  
    JP SUB_PRINT                      ;0x130e:   c3 75 12  ".u." 
;--------------------------------------
INVERSE_STRING:                       ; XREF: 0x130B 
; ESC p — Enable inverse video (swap foreground and background inks).
    DEFB 0x1b                         ;0x1311:   0x1b
    DEFB 0x70                         ;0x1312:   "p"
    DEFB 0x24                         ;0x1313:   "$"
;--------------------------------------
NORMAL_CMD:                           ; XREF: 
    LD DE,NORMAL_STRING               ;0x1314:   11 1a 13  "..."  
    JP SUB_PRINT                      ;0x1317:   c3 75 12  ".u." 
;--------------------------------------
NORMAL_STRING:                        ; XREF: 0x1314 
; ESC q — Disable inverse video.
    DEFB 0x1b                         ;0x131a:   0x1b
    DEFB 0x71                         ;0x131b:   "q"
    DEFB 0x24                         ;0x131c:   "$"
;--------------------------------------
PALETTE_CMD:                          ; XREF: 
    JP z,0xa55                        ;0x131d:   ca 55 0a  ".U." 
    CP 0x2c                           ;0x1320:   fe 2c  ".," 
    JP z,0xa55                        ;0x1322:   ca 55 0a  ".U." 
    JP 0xa52                          ;0x1325:   c3 52 0a  ".R." 
    LD A,0x40                         ;0x1328:   3e 40  ">@"  
    LD (0xc86),A                      ;0x132a:   32 86 0c  "2.."  
    LD DE,PALETTE_PROMPT              ;0x132d:   11 51 13  ".Q."   - References: "First ink No.(0-63),Second ink No.(0-63) :"
;--------------------------------------
C_1330:                               ; XREF: 0x12F4 
    CALL 0x7ab                        ;0x1330:   cd ab 07  "..." 
    CALL 0xc52                        ;0x1333:   cd 52 0c  ".R." 
    RET z                             ;0x1336:   c8  "." 
    ADD A,0x20                        ;0x1337:   c6 20  ". " 
    LD (BACKGROUND_COLOUR_NUMBER),A   ;0x1339:   32 7e 13  "2~."  
    LD DE,PALETTE_BACKROUND_STRING    ;0x133c:   11 7c 13  ".|."  
    CALL SUB_PRINT                    ;0x133f:   cd 75 12  ".u." 
    CALL 0xc52                        ;0x1342:   cd 52 0c  ".R." 
    RET z                             ;0x1345:   c8  "." 
    ADD A,0x20                        ;0x1346:   c6 20  ". " 
    LD (FOREGROUND_COLOUR_NUMBER),A   ;0x1348:   32 82 13  "2.."  
    LD DE,PALETTE_FOREGROUND_STRING   ;0x134b:   11 80 13  "..."  
    JP SUB_PRINT                      ;0x134e:   c3 75 12  ".u." 
;--------------------------------------
PALETTE_PROMPT:                       ; XREF: 0x132D 
    DEFB "First ink No.(0-63),Second ink No.(0-63) :", 0x24  ;0x1351:   0x1351 to 0x137e
;--------------------------------------
PALETTE_BACKROUND_STRING:             ; XREF: 0x133C 
; ESC c <ink> — Set background and border ink colour (<ink> is CHR$(32 + colour_number)).
    DEFB 0x1b                         ;0x137c:   0x1b
    DEFB 0x63                         ;0x137d:   "c"
;--------------------------------------
BACKGROUND_COLOUR_NUMBER:             ; XREF: 0x1339 
    DEFB 0x0                          ;0x137e:   0x0
    DEFB 0x24                         ;0x137f:   "$"
;--------------------------------------
PALETTE_FOREGROUND_STRING:            ; XREF: 0x134B 
; ESC b <ink> — Set foreground ink colour (<ink> is CHR$(32 + colour_number)).
    DEFB 0x1b                         ;0x1380:   0x1b
    DEFB 0x62                         ;0x1381:   "b"
;--------------------------------------
FOREGROUND_COLOUR_NUMBER:             ; XREF: 0x1348 
    DEFB 0x0                          ;0x1382:   0x0
    DEFB 0x24                         ;0x1383:   "$"
;--------------------------------------
INK_CMD:                              ; XREF: 
    LD HL,SCR_SET_INK                 ;0x1384:   21 32 bc  "!2."  
    LD (FIRMWARE_ROUTINE_ADDR),HL     ;0x1387:   22 51 12  ""Q."  
    LD A,0x10                         ;0x138a:   3e 10  ">."  
    LD (0xc86),A                      ;0x138c:   32 86 0c  "2.."  
    LD DE,COLOUR_PROMPT               ;0x138f:   11 ae 13  "..."   - References: "Ink No.(0-15),Colour No.(0-26) :"
    CALL 0x7ab                        ;0x1392:   cd ab 07  "..." 
    CALL 0xc52                        ;0x1395:   cd 52 0c  ".R." 
    RET z                             ;0x1398:   c8  "." 
    LD (TMP_BYTE_STORE),A             ;0x1399:   32 ad 13  "2.."  
    LD A,0x1b                         ;0x139c:   3e 1b  ">."  
    LD (0xc86),A                      ;0x139e:   32 86 0c  "2.."  
    CALL 0xc52                        ;0x13a1:   cd 52 0c  ".R." 
    RET z                             ;0x13a4:   c8  "." 
    LD B,A                            ;0x13a5:   47  "G" 
    LD C,B                            ;0x13a6:   48  "H" 
    LD A,(TMP_BYTE_STORE)             ;0x13a7:   3a ad 13  ":.."  
;--------------------------------------
C_13AA:                               ; XREF: 0x135A 
    JP SETUP_USERF                    ;0x13aa:   c3 40 12  ".@." 
;--------------------------------------
TMP_BYTE_STORE:                       ; XREF: 0x14A7 0x13A7 0x14EA 0x1211 0x1399 0x121E 
    DEFB 0x0                          ;0x13ad:   0x0
;--------------------------------------
COLOUR_PROMPT:                        ; XREF: 0x138F 
    DEFB "Ink No.(0-15),Colour No.(0-26) :", 0x24  ;0x13ae:   0x13ae to 0x13d1
;--------------------------------------
PEN_CMD:                              ; XREF: 
    LD HL,TXT_SET_PEN                 ;0x13cf:   21 90 bb  "!.."  
    LD (FIRMWARE_ROUTINE_ADDR),HL     ;0x13d2:   22 51 12  ""Q."  
    LD A,0x10                         ;0x13d5:   3e 10  ">."  
    LD (0xc86),A                      ;0x13d7:   32 86 0c  "2.."  
    LD DE,PEN_PROMPT                  ;0x13da:   11 e7 13  "..."   - References: "Pen No.(0-15) :"
    CALL 0x7ab                        ;0x13dd:   cd ab 07  "..." 
    CALL 0xc52                        ;0x13e0:   cd 52 0c  ".R." 
    RET z                             ;0x13e3:   c8  "." 
    JP SETUP_USERF                    ;0x13e4:   c3 40 12  ".@." 
;--------------------------------------
PEN_PROMPT:                           ; XREF: 0x13DA 
    DEFB "Pen No.(0-15) :", 0x24      ;0x13e7:   0x13e7 to 0x13f9
;--------------------------------------
PAPER_CMD:                            ; XREF: 
    LD HL,TXT_SET_PAPER               ;0x13f7:   21 96 bb  "!.."  
    LD (FIRMWARE_ROUTINE_ADDR),HL     ;0x13fa:   22 51 12  ""Q."  
    LD A,0x10                         ;0x13fd:   3e 10  ">."  
    LD (0xc86),A                      ;0x13ff:   32 86 0c  "2.."  
    LD DE,PAPER_PROMPT                ;0x1402:   11 0f 14  "..."   - References: "Paper No.(0-15) :"
    CALL 0x7ab                        ;0x1405:   cd ab 07  "..." 
;--------------------------------------
C_1408:                               ; XREF: 0x13CC 
    CALL 0xc52                        ;0x1408:   cd 52 0c  ".R." 
    RET z                             ;0x140b:   c8  "." 
    JP SETUP_USERF                    ;0x140c:   c3 40 12  ".@." 
;--------------------------------------
PAPER_PROMPT:                         ; XREF: 0x1402 
    DEFB "Paper No.(0-15) :", 0x24    ;0x140f:   0x140f to 0x1423
;--------------------------------------
S_1421:                               ; XREF: 0x1439 
    DEFB "Colour No.(0-26) :", 0x24   ;0x1421:   0x1421 to 0x1436
;--------------------------------------
BORDER_CMD:                           ; XREF: 0x114B 
    LD A,0x1b                         ;0x1434:   3e 1b  ">."  
    LD (0xc86),A                      ;0x1436:   32 86 0c  "2.."  
    LD DE,S_1421                      ;0x1439:   11 21 14  ".!."   - References: "Colour No.(0-26) :"
    CALL 0x7ab                        ;0x143c:   cd ab 07  "..." 
    CALL 0xc52                        ;0x143f:   cd 52 0c  ".R." 
    RET z                             ;0x1442:   c8  "." 
    LD HL,SCR_SET_BORDER              ;0x1443:   21 38 bc  "!8."  
    LD (FIRMWARE_ROUTINE_ADDR),HL     ;0x1446:   22 51 12  ""Q."  
    LD B,A                            ;0x1449:   47  "G" 
    LD C,B                            ;0x144a:   48  "H" 
    JP SETUP_USERF                    ;0x144b:   c3 40 12  ".@." 
    DI                                ;0x144e:   f3  "." 
    LD HL,SETLST                      ;0x144f:   21 5d 14  "!]."  
    LD DE,0xc100                      ;0x1452:   11 00 c1  "..."  
    LD BC,0x100                       ;0x1455:   01 00 01  "..."  
    LDIR                              ;0x1458:   ed b0  ".." 
;--------------------------------------
C_145A:                               ; XREF: 0x141E 
    JP 0xc100                         ;0x145a:   c3 00 c1  "..." 
;--------------------------------------
SETLST:                               ; XREF: 0x144F 
    LD BC,0x7f89                      ;0x145d:   01 89 7f  "..."  
    OUT (C),C                         ;0x1460:   ed 49  ".I" 
    LD HL,0xc006                      ;0x1462:   21 06 c0  "!.."  
    LD C,0                            ;0x1465:   0e 00  ".."  
    JP 0x61c                          ;0x1467:   c3 1c 06  "..." 
    LD A,0xff                         ;0x146a:   3e ff  ">."  
    LD (0xc86),A                      ;0x146c:   32 86 0c  "2.."  
    LD DE,PRINTER_STRING              ;0x146f:   11 81 14  "..."   - References: "Printer string :"
    CALL 0x7ab                        ;0x1472:   cd ab 07  "..." 
;--------------------------------------
C_1475:                               ; XREF: 0x147F 
    CALL 0xc52                        ;0x1475:   cd 52 0c  ".R." 
    RET z                             ;0x1478:   c8  "." 
    LD E,A                            ;0x1479:   5f  "_" 
    LD C,5                            ;0x147a:   0e 05  ".."  
    CALL CPM_BDOS                     ;0x147c:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    JR C_1475                         ;0x147f:   18 f4  ".." 
;--------------------------------------
PRINTER_STRING:                       ; XREF: 0x146F 
    DEFB "Printer string :", 0x24     ;0x1481:   0x1481 to 0x1494
;--------------------------------------
C_1492:                               ; XREF: 
    LD HL,KM_SET_EXPAND               ;0x1492:   21 0f bb  "!.."  
    LD (FIRMWARE_ROUTINE_ADDR),HL     ;0x1495:   22 51 12  ""Q."  
    LD A,0xff                         ;0x1498:   3e ff  ">."  
    LD (0xc86),A                      ;0x149a:   32 86 0c  "2.."  
    LD DE,EXP_PROMPT                  ;0x149d:   11 0b 15  "..."   - References: "Exp No.(128-159),String :"
    CALL 0x7ab                        ;0x14a0:   cd ab 07  "..." 
    CALL 0xc52                        ;0x14a3:   cd 52 0c  ".R." 
    RET z                             ;0x14a6:   c8  "." 
    LD (TMP_BYTE_STORE),A             ;0x14a7:   32 ad 13  "2.."  
    CALL C_14F1                       ;0x14aa:   cd f1 14  "..." 
    RET z                             ;0x14ad:   c8  "." 
    LD C,0                            ;0x14ae:   0e 00  ".."  
    PUSH HL                           ;0x14b0:   e5  "." 
;--------------------------------------
C_14B1:                               ; XREF: 0x14B7 
    LD A,(HL)                         ;0x14b1:   7e  "~" 
    OR A                              ;0x14b2:   b7  "." 
    JR z,C_14B9                       ;0x14b3:   28 04  "(." 
    INC C                             ;0x14b5:   0c  "." 
    INC HL                            ;0x14b6:   23  "#" 
    JR C_14B1                         ;0x14b7:   18 f8  ".." 
;--------------------------------------
C_14B9:                               ; XREF: 0x14B3 
    POP HL                            ;0x14b9:   e1  "." 
    LD DE,0xc100                      ;0x14ba:   11 00 c1  "..."  
    LD B,C                            ;0x14bd:   41  "A" 
    LD C,0                            ;0x14be:   0e 00  ".."  
;--------------------------------------
C_14C0:                               ; XREF: 0x14E3 
    LD A,(HL)                         ;0x14c0:   7e  "~" 
    CP 0x25                           ;0x14c1:   fe 25  ".%" 
    JR nz,C_14D2                      ;0x14c3:   20 0d  " ." 
    INC HL                            ;0x14c5:   23  "#" 
    DEC B                             ;0x14c6:   05  "." 
    LD A,(HL)                         ;0x14c7:   7e  "~" 
    AND 0x5f                          ;0x14c8:   e6 5f  "._" 
    SUB 0x40                          ;0x14ca:   d6 40  ".@" 
    LD (DE),A                         ;0x14cc:   12  "." 
    INC C                             ;0x14cd:   0c  "." 
    INC DE                            ;0x14ce:   13  "." 
    INC HL                            ;0x14cf:   23  "#" 
    JR C_14E3                         ;0x14d0:   18 11  ".." 
;--------------------------------------
C_14D2:                               ; XREF: 0x14C3 
    CP 0x7c                           ;0x14d2:   fe 7c  ".|" 
    JR nz,C_14DE                      ;0x14d4:   20 08  " ." 
    LD A,0x21                         ;0x14d6:   3e 21  ">!"  
    LD (DE),A                         ;0x14d8:   12  "." 
    INC C                             ;0x14d9:   0c  "." 
    INC DE                            ;0x14da:   13  "." 
    INC HL                            ;0x14db:   23  "#" 
    JR C_14E3                         ;0x14dc:   18 05  ".." 
;--------------------------------------
C_14DE:                               ; XREF: 0x14D4 
    LD A,(HL)                         ;0x14de:   7e  "~" 
    LD (DE),A                         ;0x14df:   12  "." 
    INC C                             ;0x14e0:   0c  "." 
    INC DE                            ;0x14e1:   13  "." 
    INC HL                            ;0x14e2:   23  "#" 
;--------------------------------------
C_14E3:                               ; XREF: 0x14D0 
    DJNZ C_14C0                       ;0x14e3:   10 db  ".." 
    XOR A                             ;0x14e5:   af  "." 
    LD (DE),A                         ;0x14e6:   12  "." 
    LD HL,0xc100                      ;0x14e7:   21 00 c1  "!.."  
    LD A,(TMP_BYTE_STORE)             ;0x14ea:   3a ad 13  ":.."  
    LD B,A                            ;0x14ed:   47  "G" 
    JP SETUP_USERF                    ;0x14ee:   c3 40 12  ".@." 
;--------------------------------------
C_14F1:                               ; XREF: 0x14AA 
    LD HL,(0xd6c)                     ;0x14f1:   2a 6c 0d  "*l."  
;--------------------------------------
C_14F4:                               ; XREF: 0x1509 
    LD (0xd6c),HL                     ;0x14f4:   22 6c 0d  ""l."  
    LD (0xd9b),HL                     ;0x14f7:   22 9b 0d  "".."  
    LD A,(HL)                         ;0x14fa:   7e  "~" 
    OR A                              ;0x14fb:   b7  "." 
    RET z                             ;0x14fc:   c8  "." 
;--------------------------------------
C_14FD:                               ; XREF: 0x1488 
    CP 0x20                           ;0x14fd:   fe 20  ". " 
    JR z,C_1508                       ;0x14ff:   28 07  "(." 
    CP 0x2c                           ;0x1501:   fe 2c  ".," 
    JR z,C_1508                       ;0x1503:   28 03  "(." 
    CP 0x80                           ;0x1505:   fe 80  ".." 
    RET nz                            ;0x1507:   c0  "." 
;--------------------------------------
C_1508:                               ; XREF: 0x14FF 
    INC HL                            ;0x1508:   23  "#" 
    JR C_14F4                         ;0x1509:   18 e9  ".." 
;--------------------------------------
EXP_PROMPT:                           ; XREF: 0x149D 
    DEFB "Exp No.(128-159),String :", 0x24  ;0x150b:   0x150b to 0x1527
;--------------------------------------
C_1525:                               ; XREF: 0x1671 
    PUSH DE                           ;0x1525:   d5  "." 
    PUSH BC                           ;0x1526:   c5  "." 
    LD DE,0x80                        ;0x1527:   11 80 00  "..."  
;--------------------------------------
:                                     ; XREF: 
; BDOS 26, Entered with C=1Ah, DE=address. Set the Direct Memory Access address; a pointer to where CP/M should read or write data. Initially used for the transfer of 128-byte records between memory and disc, but over the years has gained many more functions.
    LD C,0x1a                         ;0x152a:   0e 1a  ".."  
    CALL CPM_BDOS                     ;0x152c:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP BC                            ;0x152f:   c1  "." 
    POP DE                            ;0x1530:   d1  "." 
    RET                               ;0x1531:   c9  "." 
    CALL CHECK_FOR_OFF_MAYBE           ;0x1532:   cd e9 15  "..." 
    LD A,C                            ;0x1535:   79  "y" 
    CP 1                              ;0x1536:   fe 01  ".." 
    JR nz,C_1562                      ;0x1538:   20 28  " (" 
    LD HL,C_1547                      ;0x153a:   21 47 15  "!G."  
;--------------------------------------
C_153D:                               ; XREF: 0x1565 
    LD DE,0xc100                      ;0x153d:   11 00 c1  "..."  
    LD BC,0x28                        ;0x1540:   01 28 00  ".(."  
    LDIR                              ;0x1543:   ed b0  ".." 
    JR C_156A                         ;0x1545:   18 23  ".#" 
;--------------------------------------
C_1547:                               ; XREF: 0x153A 
    LD H,B                            ;0x1547:   60  "`" 
    ADC A,C                           ;0x1548:   89  "." 
    PUSH AF                           ;0x1549:   f5  "." 
    RLCA                              ;0x154a:   07  "." 
    JR nc,C_155E                      ;0x154b:   30 11  "0." 
    LD B,0xef                         ;0x154d:   06 ef  ".."  
    XOR A                             ;0x154f:   af  "." 
    OUT (C),A                         ;0x1550:   ed 79  ".y" 
    SET 0,A                           ;0x1552:   cb c7  ".." 
    OUT (C),A                         ;0x1554:   ed 79  ".y" 
    RES 0,A                           ;0x1556:   cb 87  ".." 
    OUT (C),A                         ;0x1558:   ed 79  ".y" 
    SET 0,A                           ;0x155a:   cb c7  ".." 
    OUT (C),A                         ;0x155c:   ed 79  ".y" 
;--------------------------------------
C_155E:                               ; XREF: 0x150E 
    POP AF                            ;0x155e:   f1  "." 
    JP MC_SEND_PRINTER                ;0x155f:   c3 31 bd  ".1." 
    ;  
;--------------------------------------
C_1562:                               ; XREF: 0x1538 
    LD HL,C_1567                      ;0x1562:   21 67 15  "!g."  
    JR C_153D                         ;0x1565:   18 d6  ".." 
;--------------------------------------
C_1567:                               ; XREF: 0x1562 
    LD SP,0xc9bd                      ;0x1567:   31 bd c9  "1.."  
;--------------------------------------
C_156A:                               ; XREF: 0x1545 
    LD HL,C_1578                      ;0x156a:   21 78 15  "!x."  
    LD DE,0xc000                      ;0x156d:   11 00 c0  "..."  
    LD BC,0x21                        ;0x1570:   01 21 00  ".!."  
    LDIR                              ;0x1573:   ed b0  ".." 
    JP 0xc000                         ;0x1575:   c3 00 c0  "..." 
;--------------------------------------
C_1578:                               ; XREF: 0x156A 
    DI                                ;0x1578:   f3  "." 
    LD BC,0x7fc1                      ;0x1579:   01 c1 7f  "..."  
    OUT (C),C                         ;0x157c:   ed 49  ".I" 
    LD HL,0xc100                      ;0x157e:   21 00 c1  "!.."  
    LD DE,0x214                       ;0x1581:   11 14 02  "..."  
    LD BC,2                           ;0x1584:   01 02 00  "..."  
    LDIR                              ;0x1587:   ed b0  ".." 
    LD DE,0x8960                      ;0x1589:   11 60 89  ".`."  
    LD BC,0x19                        ;0x158c:   01 19 00  "..."  
    LDIR                              ;0x158f:   ed b0  ".." 
    LD BC,0x7fc2                      ;0x1591:   01 c2 7f  "..."  
    OUT (C),C                         ;0x1594:   ed 49  ".I" 
    EI                                ;0x1596:   fb  "." 
    RET                               ;0x1597:   c9  "." 
    NOP                               ;0x1598:   00  "." 
    LD HL,0x506                       ;0x1599:   21 06 05  "!.."  
    PUSH HL                           ;0x159c:   e5  "." 
    CALL 0xad8                        ;0x159d:   cd d8 0a  "..." 
    JR z,LPRINT                       ;0x15a0:   28 1e  "(." 
;--------------------------------------
C_15A2:                               ; XREF: 0x15D4 
    LD A,0x7f                         ;0x15a2:   3e 7f  ">."  
    LD (0xd9f),A                      ;0x15a4:   32 9f 0d  "2.."  
    LD C,15                           ;0x15a7:   0e 0f  ".."  
    CALL 0x76c                        ;0x15a9:   cd 6c 07  ".l." 
;--------------------------------------
C_15AC:                               ; XREF: 0x15BE 
    CALL 0x966                        ;0x15ac:   cd 66 09  ".f." 
    CALL 0xbc4                        ;0x15af:   cd c4 0b  "..." 
    RET nz                            ;0x15b2:   c0  "." 
    CP 0x1a                           ;0x15b3:   fe 1a  ".." 
    RET z                             ;0x15b5:   c8  "." 
    PUSH DE                           ;0x15b6:   d5  "." 
    LD E,A                            ;0x15b7:   5f  "_" 
    LD C,5                            ;0x15b8:   0e 05  ".."  
    CALL CPM_BDOS                     ;0x15ba:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP DE                            ;0x15bd:   d1  "." 
    JR C_15AC                         ;0x15be:   18 ec  ".." 
;--------------------------------------
LPRINT:                               ; XREF: 0x15A0 
; Lprint, but whats up with the 0x9?? calls?
    LD DE,LPRINT_PROMPT               ;0x15c0:   11 d6 15  "..."   - References: "Lprint filename : "
    CALL 0x949                        ;0x15c3:   cd 49 09  ".I." 
    CALL 0x94e                        ;0x15c6:   cd 4e 09  ".N." 
    CALL 0x9f6                        ;0x15c9:   cd f6 09  "..." 
    LD A,(HL)                         ;0x15cc:   7e  "~" 
    CP 0                              ;0x15cd:   fe 00  ".." 
    RET z                             ;0x15cf:   c8  "." 
    CALL 0xad8                        ;0x15d0:   cd d8 0a  "..." 
    RET z                             ;0x15d3:   c8  "." 
    JR C_15A2                         ;0x15d4:   18 cc  ".." 
;--------------------------------------
LPRINT_PROMPT:                        ; XREF: 0x15C0 
    DEFB "Lprint filename : ", 0x24   ;0x15d6:   0x15d6 to 0x15eb
;--------------------------------------
CHECK_FOR_OFF_MAYBE:                  ; XREF: 0x1254 
; No idea what the first call does, but its checking HL for OFF so... *shrug*, but C=1 otherwise C=0 if OFF
    CALL 0xa41                        ;0x15e9:   cd 41 0a  ".A." 
    LD C,1                            ;0x15ec:   0e 01  ".."  
    RET z                             ;0x15ee:   c8  "." 
    LD HL,(0xd9b)                     ;0x15ef:   2a 9b 0d  "*.."  
    LD A,(HL)                         ;0x15f2:   7e  "~" 
    AND 0x5f                          ;0x15f3:   e6 5f  "._" 
    CP 0x4f                           ;0x15f5:   fe 4f  ".O" 
    RET nz                            ;0x15f7:   c0  "." 
    INC HL                            ;0x15f8:   23  "#" 
    LD A,(HL)                         ;0x15f9:   7e  "~" 
    AND 0x5f                          ;0x15fa:   e6 5f  "._" 
    CP 0x46                           ;0x15fc:   fe 46  ".F" 
    RET nz                            ;0x15fe:   c0  "." 
    INC HL                            ;0x15ff:   23  "#" 
    LD A,(HL)                         ;0x1600:   7e  "~" 
    AND 0x5f                          ;0x1601:   e6 5f  "._" 
    CP 0x46                           ;0x1603:   fe 46  ".F" 
    RET nz                            ;0x1605:   c0  "." 
    LD C,0                            ;0x1606:   0e 00  ".."  
    RET                               ;0x1608:   c9  "." 
;--------------------------------------
PRINT_STRING_MISC:                    ; XREF: 0x16E8 
    LD C,9                            ;0x1609:   0e 09  ".."  
    JP CPM_BDOS                       ;0x160b:   c3 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    CALL 0xa41                        ;0x160e:   cd 41 0a  ".A." 
    JR nz,C_1642                      ;0x1611:   20 2f  " /" 
;--------------------------------------
C_1613:                               ; XREF: 0x1649 
    CALL C_1629                       ;0x1613:   cd 29 16  ".)." 
    LD C,0x18                         ;0x1616:   0e 18  ".."  
    CALL CPM_BDOS                     ;0x1618:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD C,0                            ;0x161b:   0e 00  ".."  
    LD A,L                            ;0x161d:   7d  "}" 
    CALL C_165A                       ;0x161e:   cd 5a 16  ".Z." 
;--------------------------------------
C_1621:                               ; XREF: 0x15E5 
    LD A,H                            ;0x1621:   7c  "|" 
    CALL C_165A                       ;0x1622:   cd 5a 16  ".Z." 
    JP C_1634                         ;0x1625:   c3 34 16  ".4." 
;--------------------------------------
D_1628:                               ; XREF: 0x1636 0x162F 
    DEFB 0x0                          ;0x1628:   0x0
;--------------------------------------
C_1629:                               ; XREF: 0x1613 
    DEFB 0xc5                         ;0x1629:   ('E') + 0x80
    LD C,0x19                         ;0x162a:   0e 19  ".."  
    CALL CPM_BDOS                     ;0x162c:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD (D_1628),A                     ;0x162f:   32 28 16  "2(."  
    POP BC                            ;0x1632:   c1  "." 
    RET                               ;0x1633:   c9  "." 
;--------------------------------------
C_1634:                               ; XREF: 0x1625 
    PUSH DE                           ;0x1634:   d5  "." 
    PUSH BC                           ;0x1635:   c5  "." 
    LD A,(D_1628)                     ;0x1636:   3a 28 16  ":(."  
    LD E,A                            ;0x1639:   5f  "_" 
    LD C,14                           ;0x163a:   0e 0e  ".."  
    CALL CPM_BDOS                     ;0x163c:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP BC                            ;0x163f:   c1  "." 
    POP DE                            ;0x1640:   d1  "." 
    RET                               ;0x1641:   c9  "." 
;--------------------------------------
C_1642:                               ; XREF: 0x1611 
    LD HL,(0xd6c)                     ;0x1642:   2a 6c 0d  "*l."  
    INC HL                            ;0x1645:   23  "#" 
    LD A,(HL)                         ;0x1646:   7e  "~" 
    CP 0x3a                           ;0x1647:   fe 3a  ".:" 
    JR nz,C_1613                      ;0x1649:   20 c8  " ." 
    DEC HL                            ;0x164b:   2b  "+" 
    LD A,(HL)                         ;0x164c:   7e  "~" 
    AND 15                            ;0x164d:   e6 0f  ".." 
    DEC A                             ;0x164f:   3d  "=" 
    LD C,A                            ;0x1650:   4f  "O" 
    CALL C_1629                       ;0x1651:   cd 29 16  ".)." 
    CALL C_166D                       ;0x1654:   cd 6d 16  ".m." 
    JP C_1634                         ;0x1657:   c3 34 16  ".4." 
;--------------------------------------
C_165A:                               ; XREF: 0x161E 
    PUSH HL                           ;0x165a:   e5  "." 
    LD B,8                            ;0x165b:   06 08  ".."  
;--------------------------------------
C_165D:                               ; XREF: 0x1669 
    PUSH BC                           ;0x165d:   c5  "." 
    BIT 0,A                           ;0x165e:   cb 47  ".G" 
    PUSH AF                           ;0x1660:   f5  "." 
    CALL nz,C_166D                    ;0x1661:   c4 6d 16  ".m." 
    POP AF                            ;0x1664:   f1  "." 
    RRC A                             ;0x1665:   cb 0f  ".." 
    POP BC                            ;0x1667:   c1  "." 
    INC C                             ;0x1668:   0c  "." 
    DJNZ C_165D                       ;0x1669:   10 f2  ".." 
    POP HL                            ;0x166b:   e1  "." 
    RET                               ;0x166c:   c9  "." 
;--------------------------------------
C_166D:                               ; XREF: 0x1654 
    LD A,C                            ;0x166d:   79  "y" 
    LD (D_16EB),A                     ;0x166e:   32 eb 16  "2.."  
    CALL C_1525                       ;0x1671:   cd 25 15  ".%." 
    LD A,(D_16EB)                     ;0x1674:   3a eb 16  ":.."  
    LD (D_16EC),A                     ;0x1677:   32 ec 16  "2.."  
    LD E,A                            ;0x167a:   5f  "_" 
    LD C,14                           ;0x167b:   0e 0e  ".."  
    CALL CPM_BDOS                     ;0x167d:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD C,0x11                         ;0x1680:   0e 11  ".."  
    LD DE,D_16EC                      ;0x1682:   11 ec 16  "..."  
    CALL CPM_BDOS                     ;0x1685:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD A,(D_16EB)                     ;0x1688:   3a eb 16  ":.."  
    LD E,A                            ;0x168b:   5f  "_" 
    LD C,0x2e                         ;0x168c:   0e 2e  ".."  
    CALL CPM_BDOS                     ;0x168e:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD B,3                            ;0x1691:   06 03  ".."  
;--------------------------------------
C_1693:                               ; XREF: 0x16A3 
    LD IX,0x80                        ;0x1693:   dd 21 80 00  ".!.."  
    SRL (IX+2)                        ;0x1697:   dd cb 02 3e  "...>" 
    RR (IX+1)                         ;0x169b:   dd cb 01 1e  "...." 
    RR (IX+0)                         ;0x169f:   dd cb 00 1e  "...." 
    DJNZ C_1693                       ;0x16a3:   10 ee  ".." 
    LD A,(D_16EB)                     ;0x16a5:   3a eb 16  ":.."  
    ADD A,0x41                        ;0x16a8:   c6 41  ".A" 
    LD E,A                            ;0x16aa:   5f  "_" 
    LD C,2                            ;0x16ab:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x16ad:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD C,0x1d                         ;0x16b0:   0e 1d  ".."  
    CALL CPM_BDOS                     ;0x16b2:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD A,(C_175E)                     ;0x16b5:   3a 5e 17  ":^."  
    LD B,A                            ;0x16b8:   47  "G" 
    OR A                              ;0x16b9:   b7  "." 
    JR z,C_16C3                       ;0x16ba:   28 07  "(." 
;--------------------------------------
C_16BC:                               ; XREF: 0x16C1 
    AND A                             ;0x16bc:   a7  "." 
    RR H                              ;0x16bd:   cb 1c  ".." 
    RR L                              ;0x16bf:   cb 1d  ".." 
    DJNZ C_16BC                       ;0x16c1:   10 f9  ".." 
;--------------------------------------
C_16C3:                               ; XREF: 0x16BA 
    BIT 0,L                           ;0x16c3:   cb 45  ".E" 
    JR z,C_16CC                       ;0x16c5:   28 05  "(." 
    LD DE,RO_STRING                   ;0x16c7:   11 4a 17  ".J."   - References: ": RO"
    JR C_16CF                         ;0x16ca:   18 03  ".." 
;--------------------------------------
C_16CC:                               ; XREF: 0x16C5 
    LD DE,RW_STRING                   ;0x16cc:   11 45 17  ".E."   - References: ": RW"
;--------------------------------------
C_16CF:                               ; XREF: 0x16CA 
    LD C,9                            ;0x16cf:   0e 09  ".."  
    CALL CPM_BDOS                     ;0x16d1:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD DE,SPACE_STRING                ;0x16d4:   11 4f 17  ".O."   - References: ", Space:   "
    LD C,9                            ;0x16d7:   0e 09  ".."  
    CALL CPM_BDOS                     ;0x16d9:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD H,(IX+1)                       ;0x16dc:   dd 66 01  ".f." 
    LD L,(IX+0)                       ;0x16df:   dd 6e 00  ".n." 
    CALL C_16FB                       ;0x16e2:   cd fb 16  "..." 
    LD DE,CRLF                        ;0x16e5:   11 5b 17  ".[."  
    JP PRINT_STRING_MISC              ;0x16e8:   c3 09 16  "..." 
;--------------------------------------
D_16EB:                               ; XREF: 0x1688 0x1674 0x16A5 0x166E 
    DEFB 0x0                          ;0x16eb:   0x0
;--------------------------------------
D_16EC:                               ; XREF: 0x1682 0x1677 
    DEFB 0x0                          ;0x16ec:   0x0
;--------------------------------------
FILENAME:                             ; XREF: 
    DEFB 0x3f                         ;0x16ed:   
    DEFB "???????????", 0x3f          ;0x16ee:   0x16ee to 0x16ef
    DEFB 0x0                          ;0x16fa:   0x0
;--------------------------------------
C_16FB:                               ; XREF: 0x16E2 
    LD A,L                            ;0x16fb:   7d  "}" 
    OR H                              ;0x16fc:   b4  "." 
    JR z,C_173D                       ;0x16fd:   28 3e  "(>" 
    LD B,0                            ;0x16ff:   06 00  ".."  
    LD DE,0x3e8                       ;0x1701:   11 e8 03  "..."  
    CALL C_1716                       ;0x1704:   cd 16 17  "..." 
    LD DE,0x64                        ;0x1707:   11 64 00  ".d."  
    CALL C_1716                       ;0x170a:   cd 16 17  "..." 
    LD DE,10                          ;0x170d:   11 0a 00  "..."  
    CALL C_1716                       ;0x1710:   cd 16 17  "..." 
    LD DE,1                           ;0x1713:   11 01 00  "..."  
;--------------------------------------
C_1716:                               ; XREF: 0x1704 
    XOR A                             ;0x1716:   af  "." 
;--------------------------------------
C_1717:                               ; XREF: 0x171E 
    SCF                               ;0x1717:   37  "7" 
    CCF                               ;0x1718:   3f  "?" 
    SBC HL,DE                         ;0x1719:   ed 52  ".R" 
    JR c,C_1720                       ;0x171b:   38 03  "8." 
    INC A                             ;0x171d:   3c  "<" 
    JR C_1717                         ;0x171e:   18 f7  ".." 
;--------------------------------------
C_1720:                               ; XREF: 0x171B 
    ADD HL,DE                         ;0x1720:   19  "." 
    ADD A,0x30                        ;0x1721:   c6 30  ".0" 
    LD E,A                            ;0x1723:   5f  "_" 
    CP 0x30                           ;0x1724:   fe 30  ".0" 
    CALL z,C_1737                     ;0x1726:   cc 37 17  ".7." 
    LD B,1                            ;0x1729:   06 01  ".."  
    PUSH HL                           ;0x172b:   e5  "." 
    PUSH AF                           ;0x172c:   f5  "." 
    PUSH BC                           ;0x172d:   c5  "." 
    LD C,2                            ;0x172e:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x1730:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP BC                            ;0x1733:   c1  "." 
    POP AF                            ;0x1734:   f1  "." 
    POP HL                            ;0x1735:   e1  "." 
    RET                               ;0x1736:   c9  "." 
;--------------------------------------
C_1737:                               ; XREF: 0x1726 
    LD A,1                            ;0x1737:   3e 01  ">."  
    CP B                              ;0x1739:   b8  "." 
    RET z                             ;0x173a:   c8  "." 
    POP DE                            ;0x173b:   d1  "." 
    RET                               ;0x173c:   c9  "." 
;--------------------------------------
C_173D:                               ; XREF: 0x16FD 
    LD A,0x30                         ;0x173d:   3e 30  ">0"  
    LD E,A                            ;0x173f:   5f  "_" 
    LD C,2                            ;0x1740:   0e 02  ".."  
    JP CPM_BDOS                       ;0x1742:   c3 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
;--------------------------------------
RW_STRING:                            ; XREF: 0x16CC 
    DEFB ": RW", 0x24                 ;0x1745:   0x1745 to 0x174c
;--------------------------------------
RO_STRING:                            ; XREF: 0x16C7 
    DEFB ": RO", 0x24                 ;0x174a:   0x174a to 0x1751
;--------------------------------------
SPACE_STRING:                         ; XREF: 0x16D4 
    DEFB ", Space:   ", 0x24          ;0x174f:   0x174f to 0x175d
;--------------------------------------
CRLF:                                 ; XREF: 0x16E5 
    DEFB 0xd                          ;0x175b:   
    DEFB 0xa                          ;0x175c:   0xa
    DEFB 0x24                         ;0x175d:   
;--------------------------------------
C_175E:                               ; XREF: 0x16B5 
    DEFB 0x0                          ;0x175e:   
    DEC (HL)                          ;0x175f:   35  "5" 
    NOP                               ;0x1760:   00  "." 
;--------------------------------------
:                                     ; XREF: 
; BDOS function 45 (F_ERRMODE) - Set action on hardware error, E = 255.Error code is returned in H, no error message is printed.
    LD C,0x2d                         ;0x1761:   0e 2d  ".-"  
    LD E,0xff                         ;0x1763:   1e ff  ".."  
    CALL CPM_BDOS                     ;0x1765:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
;--------------------------------------
:                                     ; XREF: 
; BDOS function 14 (DRV_SET) - Select disc. Entered with C=0Eh, E=drive number. Returns L=A=0 or 0FFh.
    LD C,14                           ;0x1768:   0e 0e  ".."  
    LD E,0                            ;0x176a:   1e 00  ".."  
    CALL CPM_BDOS                     ;0x176c:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    PUSH AF                           ;0x176f:   f5  "." 
;--------------------------------------
:                                     ; XREF: 
; BDOS function 45 (F_ERRMODE) - Set action on hardware error, E < 254 - Compatibility mode; program is terminated and an error message printed.
    LD C,0x2d                         ;0x1770:   0e 2d  ".-"  
    LD E,0                            ;0x1772:   1e 00  ".."  
    CALL CPM_BDOS                     ;0x1774:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP AF                            ;0x1777:   f1  "." 
    CP 0xff                           ;0x1778:   fe ff  ".." 
    JP z,0x506                        ;0x177a:   ca 06 05  "..." 
    LD HL,0x4fc                       ;0x177d:   21 fc 04  "!.."  
    JP 0x4d9                          ;0x1780:   c3 d9 04  "..." 
    CALL 0xad8                        ;0x1783:   cd d8 0a  "..." 
    JP z,C_17AD                       ;0x1786:   ca ad 17  "..." 
    CALL 0x79e                        ;0x1789:   cd 9e 07  "..." 
    JP nz,C_17AD                      ;0x178c:   c2 ad 17  "..." 
    LD DE,0xd14                       ;0x178f:   11 14 0d  "..."  
    CALL 0x949                        ;0x1792:   cd 49 09  ".I." 
    LD HL,(0xd9b)                     ;0x1795:   2a 9b 0d  "*.."  
    LD C,0x20                         ;0x1798:   0e 20  ". "  
    CALL 0xc2a                        ;0x179a:   cd 2a 0c  ".*." 
    LD DE,0xd1b                       ;0x179d:   11 1b 0d  "..."  
    CALL 0x941                        ;0x17a0:   cd 41 09  ".A." 
    CALL 0xc09                        ;0x17a3:   cd 09 0c  "..." 
    LD A,L                            ;0x17a6:   7d  "}" 
    AND 0x5f                          ;0x17a7:   e6 5f  "._" 
    CP 0x59                           ;0x17a9:   fe 59  ".Y" 
    RET nz                            ;0x17ab:   c0  "." 
    OR A                              ;0x17ac:   b7  "." 
;--------------------------------------
C_17AD:                               ; XREF: 0x1786 
    LD C,0x13                         ;0x17ad:   0e 13  ".."  
    JP 0x76c                          ;0x17af:   c3 6c 07  ".l." 
    CALL 0xad8                        ;0x17b2:   cd d8 0a  "..." 
    PUSH AF                           ;0x17b5:   f5  "." 
    LD HL,0x10                        ;0x17b6:   21 10 00  "!.."  
    ADD HL,DE                         ;0x17b9:   19  "." 
    EX DE,HL                          ;0x17ba:   eb  "." 
    PUSH DE                           ;0x17bb:   d5  "." 
    PUSH HL                           ;0x17bc:   e5  "." 
    LD C,0x10                         ;0x17bd:   0e 10  ".."  
    CALL 0xbae                        ;0x17bf:   cd ae 0b  "..." 
    CALL 0xad8                        ;0x17c2:   cd d8 0a  "..." 
    POP HL                            ;0x17c5:   e1  "." 
    POP DE                            ;0x17c6:   d1  "." 
    CALL 0x792                        ;0x17c7:   cd 92 07  "..." 
    LD C,0x17                         ;0x17ca:   0e 17  ".."  
    POP AF                            ;0x17cc:   f1  "." 
    JP 0x76c                          ;0x17cd:   c3 6c 07  ".l." 
;--------------------------------------
INITIALISE:                           ; XREF: 
; Jump point from 0xc328 in CPM ROM 1. Starts with BDOS 49, DE=SCBPB address
    LD C,0x31                         ;0x17d0:   0e 31  ".1"  
    LD DE,SCBPB                       ;0x17d2:   11 e7 17  "..."  
    CALL CPM_BDOS                     ;0x17d5:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    AND 2                             ;0x17d8:   e6 02  ".." 
    CALL z,C_2060                     ;0x17da:   cc 60 20  ".` " 
    CALL C_214B                       ;0x17dd:   cd 4b 21  ".K!" 
    EI                                ;0x17e0:   fb  "." 
    LD SP,0xf2d                       ;0x17e1:   31 2d 0f  "1-."  
    JP 0x41d                          ;0x17e4:   c3 1d 04  "..." 
;--------------------------------------
SCBPB:                                ; XREF: 0x17D2 
; Byte 0=25 (0x19), Byte 1=0, This means Returns current default disk
    DEFB 0x19                         ;0x17e7:   0x19
    DEFB 0x0                          ;0x17e8:   0x0
;--------------------------------------
C_17E9:                               ; XREF: 0x1810 
    LD HL,(0xd6c)                     ;0x17e9:   2a 6c 0d  "*l."  
    INC HL                            ;0x17ec:   23  "#" 
    LD A,(HL)                         ;0x17ed:   7e  "~" 
    CP 0x3a                           ;0x17ee:   fe 3a  ".:" 
    JR nz,C_1812                      ;0x17f0:   20 20  "  " 
    DEC HL                            ;0x17f2:   2b  "+" 
    LD A,(HL)                         ;0x17f3:   7e  "~" 
    AND 15                            ;0x17f4:   e6 0f  ".." 
    DEC A                             ;0x17f6:   3d  "=" 
    LD E,A                            ;0x17f7:   5f  "_" 
    LD C,0x19                         ;0x17f8:   0e 19  ".."  
    CALL CPM_BDOS                     ;0x17fa:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    PUSH AF                           ;0x17fd:   f5  "." 
    LD C,14                           ;0x17fe:   0e 0e  ".."  
    CALL CPM_BDOS                     ;0x1800:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    CALL C_1812                       ;0x1803:   cd 12 18  "..." 
    POP AF                            ;0x1806:   f1  "." 
    LD E,A                            ;0x1807:   5f  "_" 
    LD C,14                           ;0x1808:   0e 0e  ".."  
    JP CPM_BDOS                       ;0x180a:   c3 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    CALL 0xa41                        ;0x180d:   cd 41 0a  ".A." 
    JR nz,C_17E9                      ;0x1810:   20 d7  " ." 
;--------------------------------------
C_1812:                               ; XREF: 0x17F0 
    CALL C_1525                       ;0x1812:   cd 25 15  ".%." 
    CALL C_18EB                       ;0x1815:   cd eb 18  "..." 
    LD HL,0x9000                      ;0x1818:   21 00 90  "!.."  
    LD (D_18D1),HL                    ;0x181b:   22 d1 18  "".."  
    XOR A                             ;0x181e:   af  "." 
    LD (D_18D3),A                     ;0x181f:   32 d3 18  "2.."  
    LD DE,D_18DC                      ;0x1822:   11 dc 18  "..."  
    LD C,0x11                         ;0x1825:   0e 11  ".."  
    CALL CPM_BDOS                     ;0x1827:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    CP 0xff                           ;0x182a:   fe ff  ".." 
    JP z,C_188E                       ;0x182c:   ca 8e 18  "..." 
;--------------------------------------
C_182F:                               ; XREF: 0x186B 
    LD HL,0x80                        ;0x182f:   21 80 00  "!.."  
    OR A                              ;0x1832:   b7  "." 
    JR z,C_183C                       ;0x1833:   28 07  "(." 
    LD B,A                            ;0x1835:   47  "G" 
;--------------------------------------
C_1836:                               ; XREF: 0x183A 
    LD DE,0x20                        ;0x1836:   11 20 00  ". ."  
    ADD HL,DE                         ;0x1839:   19  "." 
    DJNZ C_1836                       ;0x183a:   10 fa  ".." 
;--------------------------------------
C_183C:                               ; XREF: 0x1833 
    LD DE,12                          ;0x183c:   11 0c 00  "..."  
    ADD HL,DE                         ;0x183f:   19  "." 
    LD A,(HL)                         ;0x1840:   7e  "~" 
    CP 0                              ;0x1841:   fe 00  ".." 
    JR nz,C_185F                      ;0x1843:   20 1a  " ." 
    LD DE,12                          ;0x1845:   11 0c 00  "..."  
    SBC HL,DE                         ;0x1848:   ed 52  ".R" 
    INC HL                            ;0x184a:   23  "#" 
    LD DE,(D_18D1)                    ;0x184b:   ed 5b d1 18  ".[.."  
    LD BC,11                          ;0x184f:   01 0b 00  "..."  
    LDIR                              ;0x1852:   ed b0  ".." 
    LD (D_18D1),DE                    ;0x1854:   ed 53 d1 18  ".S.."  
    LD A,(D_18D3)                     ;0x1858:   3a d3 18  ":.."  
    INC A                             ;0x185b:   3c  "<" 
    LD (D_18D3),A                     ;0x185c:   32 d3 18  "2.."  
;--------------------------------------
C_185F:                               ; XREF: 0x1843 
    LD C,0x12                         ;0x185f:   0e 12  ".."  
    LD DE,D_18DC                      ;0x1861:   11 dc 18  "..."  
    CALL CPM_BDOS                     ;0x1864:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    CP 0xff                           ;0x1867:   fe ff  ".." 
    JR z,C_186D                       ;0x1869:   28 02  "(." 
    JR C_182F                         ;0x186b:   18 c2  ".." 
;--------------------------------------
C_186D:                               ; XREF: 0x1869 
    CALL C_196A                       ;0x186d:   cd 6a 19  ".j." 
    LD DE,0x9000                      ;0x1870:   11 00 90  "..."  
    LD A,(D_18D3)                     ;0x1873:   3a d3 18  ":.."  
    LD B,A                            ;0x1876:   47  "G" 
;--------------------------------------
C_1877:                               ; XREF: 0x188C 
    PUSH BC                           ;0x1877:   c5  "." 
    CALL C_189F                       ;0x1878:   cd 9f 18  "..." 
    PUSH DE                           ;0x187b:   d5  "." 
    LD DE,D_18D4                      ;0x187c:   11 d4 18  "..."  
    LD C,9                            ;0x187f:   0e 09  ".."  
    CALL CPM_BDOS                     ;0x1881:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP DE                            ;0x1884:   d1  "." 
    LD HL,11                          ;0x1885:   21 0b 00  "!.."  
    ADD HL,DE                         ;0x1888:   19  "." 
    LD E,L                            ;0x1889:   5d  "]" 
    LD D,H                            ;0x188a:   54  "T" 
    POP BC                            ;0x188b:   c1  "." 
    DJNZ C_1877                       ;0x188c:   10 e9  ".." 
;--------------------------------------
C_188E:                               ; XREF: 0x182C 
    LD DE,CRLFLF_SPACE                ;0x188e:   11 24 19  ".$."  
    LD C,9                            ;0x1891:   0e 09  ".."  
    CALL CPM_BDOS                     ;0x1893:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    CALL 0x193b                       ;0x1896:   cd 3b 19  ".;." 
    LD DE,K_FREE_STRING               ;0x1899:   11 2c 19  ".,."   - References: "k free."
    JP PRINT_STRING_MISC              ;0x189c:   c3 09 16  "..." 
;--------------------------------------
C_189F:                               ; XREF: 0x1878 
    PUSH HL                           ;0x189f:   e5  "." 
    PUSH DE                           ;0x18a0:   d5  "." 
    PUSH BC                           ;0x18a1:   c5  "." 
    LD B,8                            ;0x18a2:   06 08  ".."  
    CALL PRINT_7BIT_ONLY              ;0x18a4:   cd c0 18  "..." 
    PUSH DE                           ;0x18a7:   d5  "." 
    LD E,0x20                         ;0x18a8:   1e 20  ". "  
    LD C,2                            ;0x18aa:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x18ac:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD E,0x2e                         ;0x18af:   1e 2e  ".."  
    LD C,2                            ;0x18b1:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x18b3:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP DE                            ;0x18b6:   d1  "." 
    LD B,3                            ;0x18b7:   06 03  ".."  
    CALL PRINT_7BIT_ONLY              ;0x18b9:   cd c0 18  "..." 
    POP BC                            ;0x18bc:   c1  "." 
    POP DE                            ;0x18bd:   d1  "." 
    POP HL                            ;0x18be:   e1  "." 
    RET                               ;0x18bf:   c9  "." 
;--------------------------------------
PRINT_7BIT_ONLY:                      ; XREF: 0x18A4 
    PUSH BC                           ;0x18c0:   c5  "." 
    PUSH DE                           ;0x18c1:   d5  "." 
    LD A,(DE)                         ;0x18c2:   1a  "." 
    RES 7,A                           ;0x18c3:   cb bf  ".." 
    LD E,A                            ;0x18c5:   5f  "_" 
    LD C,2                            ;0x18c6:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x18c8:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP DE                            ;0x18cb:   d1  "." 
    INC DE                            ;0x18cc:   13  "." 
    POP BC                            ;0x18cd:   c1  "." 
    DJNZ PRINT_7BIT_ONLY              ;0x18ce:   10 f0  ".." 
    RET                               ;0x18d0:   c9  "." 
;--------------------------------------
D_18D1:                               ; XREF: 0x184B 0x181B 0x1854 
    DEFB 0x0                          ;0x18d1:   0x0
    DEFB 0x0                          ;0x18d2:   0x0
;--------------------------------------
D_18D3:                               ; XREF: 0x196F 0x1873 0x1858 0x185C 0x181F 
    DEFB 0x0                          ;0x18d3:   0x0
;--------------------------------------
D_18D4:                               ; XREF: 0x187C 
    DEFB 0x20                         ;0x18d4:   " "
    DEFB 0x20                         ;0x18d5:   " "
    DEFB 0x20                         ;0x18d6:   " "
    DEFB 0x3a                         ;0x18d7:   ":"
    DEFB 0x20                         ;0x18d8:   " "
    DEFB 0x20                         ;0x18d9:   " "
    DEFB 0x20                         ;0x18da:   " "
    DEFB 0x24                         ;0x18db:   "$"
;--------------------------------------
D_18DC:                               ; XREF: 0x1861 0x1822 
    DEFB 0x0                          ;0x18dc:   0x0
;--------------------------------------
FILENAME_SECOND:                      ; XREF: 
    DEFB 0x3f                         ;0x18dd:   
    DEFB "???????????", 0x3f          ;0x18de:   0x18de to 0x18df
    DEFB 0x0                          ;0x18ea:   0x0
;--------------------------------------
C_18EB:                               ; XREF: 0x1815 
    LD DE,DRIVE_PROMPT                ;0x18eb:   11 16 19  "..."   - References: "Drive "
    CALL PRINT_STRING_MISC            ;0x18ee:   cd 09 16  "..." 
    LD DE,D_1937                      ;0x18f1:   11 37 19  ".7."  
    LD A,0x3e                         ;0x18f4:   3e 3e  ">>"  
;--------------------------------------
C_18F6:                               ; XREF: 0x18D4 
    LD (DE),A                         ;0x18f6:   12  "." 
    LD C,0x31                         ;0x18f7:   0e 31  ".1"  
    CALL CPM_BDOS                     ;0x18f9:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    CALL C_1B77                       ;0x18fc:   cd 77 1b  ".w." 
    CALL C_1B9F                       ;0x18ff:   cd 9f 1b  "..." 
    LD DE,USER_STRING                 ;0x1902:   11 1d 19  "..."   - References: " user "
    LD C,9                            ;0x1905:   0e 09  ".."  
    CALL CPM_BDOS                     ;0x1907:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD A,(0xd70)                      ;0x190a:   3a 70 0d  ":p."  
    CALL 0xc13                        ;0x190d:   cd 13 0c  "..." 
    LD DE,S_1933                      ;0x1910:   11 33 19  ".3."  
    JP PRINT_STRING_MISC              ;0x1913:   c3 09 16  "..." 
;--------------------------------------
DRIVE_PROMPT:                         ; XREF: 0x18EB 
    DEFB "Drive ", 0x24               ;0x1916:   0x1916 to 0x191f
;--------------------------------------
USER_STRING:                          ; XREF: 0x1902 
    DEFB " user ", 0x24               ;0x191d:   0x191d to 0x1926
;--------------------------------------
CRLFLF_SPACE:                         ; XREF: 0x188E 
    DEFB 0xd                          ;0x1924:   
    DEFB 0xa                          ;0x1925:   0xa
    DEFB 0xa                          ;0x1926:   0xa
    DEFB "    ", 0x20                 ;0x1927:   0x1927 to 0x1928
;--------------------------------------
K_FREE_STRING:                        ; XREF: 0x1899 
    DEFB "k free.", 0x0d              ;0x192c:   0x192c to 0x1936
    DEFB 0xa                          ;0x1934:   0xa
    DEFB 0xa                          ;0x1935:   0xa
    DEFB 0x24                         ;0x1936:   
;--------------------------------------
D_1937:                               ; XREF: 0x18F1 
    DEFB 0x0                          ;0x1937:   
    DEFB 0x0                          ;0x1938:   0x0
    DEFB 0x0                          ;0x1939:   0x0
    DEFB 0x0                          ;0x193a:   0x0
;--------------------------------------
:                                     ; XREF: 0x1896 
; BDOS function 25 (DRV_GET) - Return current drive. Entered with C=19h. Returns drive in A. Returns currently selected drive. 0 => A:, 1 => B: etc.
    LD C,0x19                         ;0x193b:   0e 19  ".."  
    CALL CPM_BDOS                     ;0x193d:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
;--------------------------------------
:                                     ; XREF: 
; BDOS function 14 (DRV_SET) - Select disc. The drive number passed to this routine is 0 for A:, 1 for B: up to 15 for P:.
    LD C,14                           ;0x1940:   0e 0e  ".."  
    LD E,A                            ;0x1942:   5f  "_" 
    PUSH DE                           ;0x1943:   d5  "." 
    CALL CPM_BDOS                     ;0x1944:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
;--------------------------------------
:                                     ; XREF: 
; BDOS function 46 (DRV_SPACE) - Find free space on a drive. Entered with C=2Eh, E=drive. Returns error codes in BA and HL. Sets the three bytes at the DMA address to the number of free 128-byte records on the disc, low byte first. E is the drive (0 for A:, 1 for B: etc.). If on return A=0FFh, there is a hardware error in H.
    LD C,0x2e                         ;0x1947:   0e 2e  ".."  
;--------------------------------------
C_1949:                               ; XREF: 0x1927 
    POP DE                            ;0x1949:   d1  "." 
    CALL CPM_BDOS                     ;0x194a:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD B,3                            ;0x194d:   06 03  ".."  
;--------------------------------------
C_194F:                               ; XREF: 0x195F 
    LD IX,0x80                        ;0x194f:   dd 21 80 00  ".!.."  
    SRL (IX+2)                        ;0x1953:   dd cb 02 3e  "...>" 
    RR (IX+1)                         ;0x1957:   dd cb 01 1e  "...." 
    RR (IX+0)                         ;0x195b:   dd cb 00 1e  "...." 
    DJNZ C_194F                       ;0x195f:   10 ee  ".." 
    LD H,(IX+1)                       ;0x1961:   dd 66 01  ".f." 
    LD L,(IX+0)                       ;0x1964:   dd 6e 00  ".n." 
    JP C_16FB                         ;0x1967:   c3 fb 16  "..." 
;--------------------------------------
C_196A:                               ; XREF: 0x186D 
    LD HL,0x9000                      ;0x196a:   21 00 90  "!.."  
    LD C,0                            ;0x196d:   0e 00  ".."  
    LD A,(D_18D3)                     ;0x196f:   3a d3 18  ":.."  
    DEC A                             ;0x1972:   3d  "=" 
    OR A                              ;0x1973:   b7  "." 
    RET z                             ;0x1974:   c8  "." 
    LD B,A                            ;0x1975:   47  "G" 
;--------------------------------------
C_1976:                               ; XREF: 0x198C 
    PUSH BC                           ;0x1976:   c5  "." 
    PUSH HL                           ;0x1977:   e5  "." 
    CALL C_1994                       ;0x1978:   cd 94 19  "..." 
    LD E,L                            ;0x197b:   5d  "]" 
    LD D,H                            ;0x197c:   54  "T" 
    POP HL                            ;0x197d:   e1  "." 
    PUSH HL                           ;0x197e:   e5  "." 
    CALL C_19C7                       ;0x197f:   cd c7 19  "..." 
    POP HL                            ;0x1982:   e1  "." 
    CALL c,C_199B                     ;0x1983:   dc 9b 19  "..." 
    CALL C_1994                       ;0x1986:   cd 94 19  "..." 
    LD A,C                            ;0x1989:   79  "y" 
    POP BC                            ;0x198a:   c1  "." 
    LD C,A                            ;0x198b:   4f  "O" 
    DJNZ C_1976                       ;0x198c:   10 e8  ".." 
    LD A,C                            ;0x198e:   79  "y" 
    OR A                              ;0x198f:   b7  "." 
    RET z                             ;0x1990:   c8  "." 
    JP C_196A                         ;0x1991:   c3 6a 19  ".j." 
;--------------------------------------
C_1994:                               ; XREF: 0x191D 
    PUSH DE                           ;0x1994:   d5  "." 
;--------------------------------------
C_1995:                               ; XREF: 0x192D 
    LD DE,11                          ;0x1995:   11 0b 00  "..."  
    ADD HL,DE                         ;0x1998:   19  "." 
    POP DE                            ;0x1999:   d1  "." 
    RET                               ;0x199a:   c9  "." 
;--------------------------------------
C_199B:                               ; XREF: 0x1983 
    PUSH BC                           ;0x199b:   c5  "." 
    PUSH DE                           ;0x199c:   d5  "." 
    PUSH HL                           ;0x199d:   e5  "." 
    PUSH HL                           ;0x199e:   e5  "." 
    LD DE,D_19BB                      ;0x199f:   11 bb 19  "..."  
    LD BC,11                          ;0x19a2:   01 0b 00  "..."  
    LDIR                              ;0x19a5:   ed b0  ".." 
    POP DE                            ;0x19a7:   d1  "." 
    LD BC,11                          ;0x19a8:   01 0b 00  "..."  
    LDIR                              ;0x19ab:   ed b0  ".." 
    LD HL,D_19BB                      ;0x19ad:   21 bb 19  "!.."  
    LD BC,11                          ;0x19b0:   01 0b 00  "..."  
    LDIR                              ;0x19b3:   ed b0  ".." 
    POP HL                            ;0x19b5:   e1  "." 
    POP DE                            ;0x19b6:   d1  "." 
    POP BC                            ;0x19b7:   c1  "." 
    LD C,1                            ;0x19b8:   0e 01  ".."  
    RET                               ;0x19ba:   c9  "." 
;--------------------------------------
D_19BB:                               ; XREF: 0x19AD 0x199F 
    DEFB 0x0                          ;0x19bb:   0x0
    DEFB 0x0                          ;0x19bc:   0x0
    DEFB 0x0                          ;0x19bd:   0x0
    DEFB 0x0                          ;0x19be:   0x0
    DEFB 0x0                          ;0x19bf:   0x0
    DEFB 0x0                          ;0x19c0:   0x0
    DEFB 0x0                          ;0x19c1:   0x0
    DEFB 0x0                          ;0x19c2:   0x0
    DEFB 0x0                          ;0x19c3:   0x0
    DEFB 0x0                          ;0x19c4:   0x0
    DEFB 0x0                          ;0x19c5:   0x0
    DEFB 0x0                          ;0x19c6:   0x0
;--------------------------------------
C_19C7:                               ; XREF: 0x197F 
    LD A,(DE)                         ;0x19c7:   1a  "." 
    CP (HL)                           ;0x19c8:   be  "." 
    JR z,C_19CC                       ;0x19c9:   28 01  "(." 
    RET                               ;0x19cb:   c9  "." 
;--------------------------------------
C_19CC:                               ; XREF: 0x19C9 
    INC HL                            ;0x19cc:   23  "#" 
    INC DE                            ;0x19cd:   13  "." 
    JR C_19C7                         ;0x19ce:   18 f7  ".." 
    LD DE,DRIVE_SEARCH_PATH_MSG       ;0x19d0:   11 97 1a  "..."   - References: "Drive Search Path: "
    LD C,9                            ;0x19d3:   0e 09  ".."  
    CALL CPM_BDOS                     ;0x19d5:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD B,4                            ;0x19d8:   06 04  ".."  
    LD C,0x4c                         ;0x19da:   0e 4c  ".L"  
;--------------------------------------
C_19DC:                               ; XREF: 0x1A0E 
    PUSH BC                           ;0x19dc:   c5  "." 
    LD DE,D_1B73                      ;0x19dd:   11 73 1b  ".s."  
    LD A,C                            ;0x19e0:   79  "y" 
    LD (DE),A                         ;0x19e1:   12  "." 
    LD C,0x31                         ;0x19e2:   0e 31  ".1"  
    CALL CPM_BDOS                     ;0x19e4:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP BC                            ;0x19e7:   c1  "." 
    CP 0xff                           ;0x19e8:   fe ff  ".." 
    JR z,C_1A10                       ;0x19ea:   28 24  "($" 
    PUSH BC                           ;0x19ec:   c5  "." 
    PUSH AF                           ;0x19ed:   f5  "." 
    LD HL,FIRST_MSG                   ;0x19ee:   21 32 1b  "!2."   - References: "1st"
    LD A,C                            ;0x19f1:   79  "y" 
    SUB 0x4c                          ;0x19f2:   d6 4c  ".L" 
    ADD A,A                           ;0x19f4:   87  "." 
    ADD A,A                           ;0x19f5:   87  "." 
    LD E,A                            ;0x19f6:   5f  "_" 
    LD D,0                            ;0x19f7:   16 00  ".."  
    ADD HL,DE                         ;0x19f9:   19  "." 
    EX DE,HL                          ;0x19fa:   eb  "." 
    CALL PRINT_STRING_MISC            ;0x19fb:   cd 09 16  "..." 
    LD DE,DRIVE_MSG                   ;0x19fe:   11 42 1b  ".B."   - References: " Drive             - "
    CALL PRINT_STRING_MISC            ;0x1a01:   cd 09 16  "..." 
    POP AF                            ;0x1a04:   f1  "." 
    CALL C_1B82                       ;0x1a05:   cd 82 1b  "..." 
    POP BC                            ;0x1a08:   c1  "." 
    CP 0                              ;0x1a09:   fe 00  ".." 
    JR z,C_1A10                       ;0x1a0b:   28 03  "(." 
    INC C                             ;0x1a0d:   0c  "." 
    DJNZ C_19DC                       ;0x1a0e:   10 cc  ".." 
;--------------------------------------
C_1A10:                               ; XREF: 0x19EA 
    LD DE,SEARCH_ORDER_MSG            ;0x1a10:   11 d2 1a  "..."  
    CALL PRINT_STRING_MISC            ;0x1a13:   cd 09 16  "..." 
    LD DE,D_1B73                      ;0x1a16:   11 73 1b  ".s."  
    LD A,0x18                         ;0x1a19:   3e 18  ">."  
    LD (DE),A                         ;0x1a1b:   12  "." 
    LD C,0x31                         ;0x1a1c:   0e 31  ".1"  
    CALL CPM_BDOS                     ;0x1a1e:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    AND 0x18                          ;0x1a21:   e6 18  ".." 
    RRC A                             ;0x1a23:   cb 0f  ".." 
    RRC A                             ;0x1a25:   cb 0f  ".." 
    RRC A                             ;0x1a27:   cb 0f  ".." 
    ADD A,A                           ;0x1a29:   87  "." 
    ADD A,A                           ;0x1a2a:   87  "." 
    ADD A,A                           ;0x1a2b:   87  "." 
    LD E,A                            ;0x1a2c:   5f  "_" 
    LD D,0                            ;0x1a2d:   16 00  ".."  
    LD HL,COM_STR                     ;0x1a2f:   21 b2 1a  "!.."   - References: "COM    "
    ADD HL,DE                         ;0x1a32:   19  "." 
    EX DE,HL                          ;0x1a33:   eb  "." 
    CALL PRINT_STRING_MISC            ;0x1a34:   cd 09 16  "..." 
    LD DE,TMP_DRIVE_MSG               ;0x1a37:   11 ed 1a  "..."  
    CALL PRINT_STRING_MISC            ;0x1a3a:   cd 09 16  "..." 
    LD DE,D_1B73                      ;0x1a3d:   11 73 1b  ".s."  
    LD A,0x50                         ;0x1a40:   3e 50  ">P"  
    LD (DE),A                         ;0x1a42:   12  "." 
    LD C,0x31                         ;0x1a43:   0e 31  ".1"  
    CALL CPM_BDOS                     ;0x1a45:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    CALL C_1B82                       ;0x1a48:   cd 82 1b  "..." 
    LD DE,CONSOLE_PAGE_MSG            ;0x1a4b:   11 12 1b  "..."   - References: "Console Page Mode     - "
    CALL PRINT_STRING_MISC            ;0x1a4e:   cd 09 16  "..." 
    LD DE,D_1B73                      ;0x1a51:   11 73 1b  ".s."  
    LD A,0x2c                         ;0x1a54:   3e 2c  ">,"  
    LD (DE),A                         ;0x1a56:   12  "." 
    LD C,0x31                         ;0x1a57:   0e 31  ".1"  
    CALL CPM_BDOS                     ;0x1a59:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    OR A                              ;0x1a5c:   b7  "." 
    JR nz,C_1A67                      ;0x1a5d:   20 08  " ." 
    LD DE,ON_STR                      ;0x1a5f:   11 2b 1b  ".+."  
    CALL PRINT_STRING_MISC            ;0x1a62:   cd 09 16  "..." 
    JR C_1A6D                         ;0x1a65:   18 06  ".." 
;--------------------------------------
C_1A67:                               ; XREF: 0x1A5D 
    LD DE,OFF_STR                     ;0x1a67:   11 2e 1b  "..."   - References: "Off"
    CALL PRINT_STRING_MISC            ;0x1a6a:   cd 09 16  "..." 
;--------------------------------------
C_1A6D:                               ; XREF: 0x1A65 
    LD DE,PROG_NAME_DISP_MSG          ;0x1a6d:   11 58 1b  ".X."  
    CALL PRINT_STRING_MISC            ;0x1a70:   cd 09 16  "..." 
    LD DE,D_1B73                      ;0x1a73:   11 73 1b  ".s."  
    LD A,0x18                         ;0x1a76:   3e 18  ">."  
    LD (DE),A                         ;0x1a78:   12  "." 
    LD C,0x31                         ;0x1a79:   0e 31  ".1"  
    CALL CPM_BDOS                     ;0x1a7b:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    AND 3                             ;0x1a7e:   e6 03  ".." 
    OR A                              ;0x1a80:   b7  "." 
    JR nz,C_1A8B                      ;0x1a81:   20 08  " ." 
    LD DE,OFF_STR                     ;0x1a83:   11 2e 1b  "..."   - References: "Off"
    CALL PRINT_STRING_MISC            ;0x1a86:   cd 09 16  "..." 
    JR C_1A91                         ;0x1a89:   18 06  ".." 
;--------------------------------------
C_1A8B:                               ; XREF: 0x1A81 
    LD DE,ON_STR                      ;0x1a8b:   11 2b 1b  ".+."  
    CALL PRINT_STRING_MISC            ;0x1a8e:   cd 09 16  "..." 
;--------------------------------------
C_1A91:                               ; XREF: 0x1A89 
    LD DE,CRLFLF_STR                  ;0x1a91:   11 b7 20  ".. "  
    JP PRINT_STRING_MISC              ;0x1a94:   c3 09 16  "..." 
;--------------------------------------
DRIVE_SEARCH_PATH_MSG:                ; XREF: 0x19D0 
    DEFB "Drive Search Path: ", 0x0d  ;0x1a97:   0x1a97 to 0x1aad
    DEFB 0xa                          ;0x1aab:   0xa
    DEFB 0xa                          ;0x1aac:   0xa
    DEFB 0x24                         ;0x1aad:   
;--------------------------------------
CRLF_ALT:                             ; XREF: 0x1B8F 
    DEFB 0x3a                         ;0x1aae:   
    DEFB 0xd                          ;0x1aaf:   
    DEFB 0xa                          ;0x1ab0:   0xa
    DEFB 0x24                         ;0x1ab1:   
;--------------------------------------
COM_STR:                              ; XREF: 0x1A2F 
    DEFB "COM    ", 0x24              ;0x1ab2:   0x1ab2 to 0x1abc
;--------------------------------------
COM_SUB_STR:                          ; XREF: 
    DEFB "COM,SUB", 0x24              ;0x1aba:   0x1aba to 0x1ac4
;--------------------------------------
SUB_COM_STR:                          ; XREF: 
    DEFB "SUB,COM", 0x24              ;0x1ac2:   0x1ac2 to 0x1acc
;--------------------------------------
PRL_COM_STR:                          ; XREF: 
    DEFB "PRL,COM", 0x24              ;0x1aca:   0x1aca to 0x1ad4
;--------------------------------------
SEARCH_ORDER_MSG:                     ; XREF: 0x1A10 
    DEFB 0xd                          ;0x1ad2:   
    DEFB 0xa                          ;0x1ad3:   0xa
    DEFB "Search Order          - ", 0x24  ;0x1ad4:   0x1ad4 to 0x1aef
;--------------------------------------
TMP_DRIVE_MSG:                        ; XREF: 0x1A37 
    DEFB 0xd                          ;0x1aed:   
    DEFB 0xa                          ;0x1aee:   0xa
    DEFB "Temporary Drive       - ", 0x24  ;0x1aef:   0x1aef to 0x1b0a
;--------------------------------------
DEFAULT_MSG:                          ; XREF: 0x1AE6 0x1B97 
    DEFB "Default", 0x0d              ;0x1b08:   0x1b08 to 0x1b12
    DEFB 0xa                          ;0x1b10:   0xa
;--------------------------------------
C_1B11:                               ; XREF: 0x1AEB 
    DEFB 0x24                         ;0x1b11:   
;--------------------------------------
CONSOLE_PAGE_MSG:                     ; XREF: 0x1A4B 
    DEFB "Console Page Mode     - ", 0x24  ;0x1b12:   0x1b12 to 0x1b2d
;--------------------------------------
ON_STR:                               ; XREF: 0x1A8B 0x1A5F 
    DEFB 0x4f                         ;0x1b2b:   
;--------------------------------------
S_1B2C:                               ; XREF: 0x1B06 
    DEFB 0x6e                         ;0x1b2c:   
    DEFB 0x24                         ;0x1b2d:   
;--------------------------------------
OFF_STR:                              ; XREF: 0x1A83 0x1A67 
    DEFB "Off", 0x24                  ;0x1b2e:   0x1b2e to 0x1b34
;--------------------------------------
FIRST_MSG:                            ; XREF: 0x19EE 
    DEFB "1st", 0x24                  ;0x1b32:   0x1b32 to 0x1b38
;--------------------------------------
SECOND_MSG:                           ; XREF: 
    DEFB "2nd", 0x24                  ;0x1b36:   0x1b36 to 0x1b3c
;--------------------------------------
THIRD_MSG:                            ; XREF: 
    DEFB "3rd", 0x24                  ;0x1b3a:   0x1b3a to 0x1b40
;--------------------------------------
FOURTH_MSG:                           ; XREF: 0x1AF8 
    DEFB "4th", 0x24                  ;0x1b3e:   0x1b3e to 0x1b44
;--------------------------------------
DRIVE_MSG:                            ; XREF: 0x19FE 
    DEFB " Drive             - ", 0x24  ;0x1b42:   0x1b42 to 0x1b5a
;--------------------------------------
PROG_NAME_DISP_MSG:                   ; XREF: 0x1A6D 
    DEFB 0xd                          ;0x1b58:   
    DEFB 0xa                          ;0x1b59:   0xa
    DEFB "Program Name Display  - ", 0x24  ;0x1b5a:   0x1b5a to 0x1b75
;--------------------------------------
D_1B73:                               ; XREF: 0x19DD 0x1A51 0x1A73 0x1A16 0x1A3D 
    DEFB 0x0                          ;0x1b73:   
;--------------------------------------
C_1B74:                               ; XREF: 0x1B52 
    NOP                               ;0x1b74:   00  "." 
    NOP                               ;0x1b75:   00  "." 
    NOP                               ;0x1b76:   00  "." 
;--------------------------------------
C_1B77:                               ; XREF: 0x18FC 
    PUSH AF                           ;0x1b77:   f5  "." 
    ADD A,0x41                        ;0x1b78:   c6 41  ".A" 
    LD E,A                            ;0x1b7a:   5f  "_" 
    LD C,2                            ;0x1b7b:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x1b7d:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP AF                            ;0x1b80:   f1  "." 
    RET                               ;0x1b81:   c9  "." 
;--------------------------------------
C_1B82:                               ; XREF: 0x1A05 
    PUSH AF                           ;0x1b82:   f5  "." 
;--------------------------------------
C_1B83:                               ; XREF: 0x1B54 
    ADD A,0x40                        ;0x1b83:   c6 40  ".@" 
    CP 0x40                           ;0x1b85:   fe 40  ".@" 
    JR z,C_1B97                       ;0x1b87:   28 0e  "(." 
    LD E,A                            ;0x1b89:   5f  "_" 
    LD C,2                            ;0x1b8a:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x1b8c:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD DE,CRLF_ALT                    ;0x1b8f:   11 ae 1a  "..."  
    CALL PRINT_STRING_MISC            ;0x1b92:   cd 09 16  "..." 
    POP AF                            ;0x1b95:   f1  "." 
    RET                               ;0x1b96:   c9  "." 
;--------------------------------------
C_1B97:                               ; XREF: 0x1B71 
    LD DE,DEFAULT_MSG                 ;0x1b97:   11 08 1b  "..."   - References: "Default"
    CALL PRINT_STRING_MISC            ;0x1b9a:   cd 09 16  "..." 
    POP AF                            ;0x1b9d:   f1  "." 
    RET                               ;0x1b9e:   c9  "." 
;--------------------------------------
C_1B9F:                               ; XREF: 0x18FF 
    LD E,0x3a                         ;0x1b9f:   1e 3a  ".:"  
    LD C,2                            ;0x1ba1:   0e 02  ".."  
    JP CPM_BDOS                       ;0x1ba3:   c3 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    CALL 0xa41                        ;0x1ba6:   cd 41 0a  ".A." 
    JP z,GET_DATE_TIME                ;0x1ba9:   ca 94 1e  "..." 
;--------------------------------------
C_1BAC:                               ; XREF: 0x1B66 
    LD C,0x69                         ;0x1bac:   0e 69  ".i"  
    LD DE,D_1D28                      ;0x1bae:   11 28 1d  ".(."  
;--------------------------------------
C_1BB1:                               ; XREF: 0x1B61 
    CALL CPM_BDOS                     ;0x1bb1:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD (D_1FA2),A                     ;0x1bb4:   32 a2 1f  "2.."  
    LD HL,(0xd9b)                     ;0x1bb7:   2a 9b 0d  "*.."  
    LD A,(HL)                         ;0x1bba:   7e  "~" 
    AND 0x5f                          ;0x1bbb:   e6 5f  "._" 
    CP 0x53                           ;0x1bbd:   fe 53  ".S" 
    JR nz,C_1BD6                      ;0x1bbf:   20 15  " ." 
    INC HL                            ;0x1bc1:   23  "#" 
    LD A,(HL)                         ;0x1bc2:   7e  "~" 
    AND 0x5f                          ;0x1bc3:   e6 5f  "._" 
    CP 0x45                           ;0x1bc5:   fe 45  ".E" 
    JP nz,C_1BD6                      ;0x1bc7:   c2 d6 1b  "..." 
    INC HL                            ;0x1bca:   23  "#" 
    LD A,(HL)                         ;0x1bcb:   7e  "~" 
    AND 0x5f                          ;0x1bcc:   e6 5f  "._" 
    CP 0x54                           ;0x1bce:   fe 54  ".T" 
    JP nz,C_1BD6                      ;0x1bd0:   c2 d6 1b  "..." 
    JP C_1C48                         ;0x1bd3:   c3 48 1c  ".H." 
;--------------------------------------
C_1BD6:                               ; XREF: 0x1BBF 
    LD DE,DATE_HELP_MSG               ;0x1bd6:   11 ea 1b  "..."   - References: "Use DATE to read date and time, or DATE SET to set date and time."
;--------------------------------------
C_1BD9:                               ; XREF: 0x1BE3 
    CALL PRINT_STRING_MISC            ;0x1bd9:   cd 09 16  "..." 
    JP 0x506                          ;0x1bdc:   c3 06 05  "..." 
;--------------------------------------
C_1BDF:                               ; XREF: 0x1D7B 
    POP BC                            ;0x1bdf:   c1  "." 
    LD DE,ILLEGAL_DATE_MSG            ;0x1be0:   11 2c 1c  ".,."   - References: "Illegal date."
    JR C_1BD9                         ;0x1be3:   18 f4  ".." 
;--------------------------------------
C_1BE5:                               ; XREF: 0x1DF3 
    LD DE,ILLEGAL_TIME_MSG            ;0x1be5:   11 3a 1c  ".:."   - References: "Illegal time."
    JR C_1BD9                         ;0x1be8:   18 ef  ".." 
;--------------------------------------
DATE_HELP_MSG:                        ; XREF: 0x1BD6 
    DEFB "Use DATE to read date and time, or DATE SET to set date and time.", 0x24  ;0x1bea:   0x1bea to 0x1c2e
;--------------------------------------
ILLEGAL_DATE_MSG:                     ; XREF: 0x1BE0 
    DEFB "Illegal date.", 0x24        ;0x1c2c:   0x1c2c to 0x1c3c
;--------------------------------------
ILLEGAL_TIME_MSG:                     ; XREF: 0x1BE5 
    DEFB "Illegal time.", 0x24        ;0x1c3a:   0x1c3a to 0x1c4a
;--------------------------------------
C_1C48:                               ; XREF: 0x1BD3 
    CALL C_1D62                       ;0x1c48:   cd 62 1d  ".b." 
    CALL C_1DDB                       ;0x1c4b:   cd db 1d  "..." 
    LD A,(D_1D27)                     ;0x1c4e:   3a 27 1d  ":'."  
    CP 0                              ;0x1c51:   fe 00  ".." 
    JP z,C_1CC8                       ;0x1c53:   ca c8 1c  "..." 
    LD HL,0                           ;0x1c56:   21 00 00  "!.."  
    LD C,0                            ;0x1c59:   0e 00  ".."  
    LD A,(D_1F9B)                     ;0x1c5b:   3a 9b 1f  ":.."  
    SUB 0x4d                          ;0x1c5e:   d6 4d  ".M" 
;--------------------------------------
C_1C60:                               ; XREF: 0x1BFA 
    LD B,A                            ;0x1c60:   47  "G" 
;--------------------------------------
C_1C61:                               ; XREF: 0x1C81 
    LD DE,0x16d                       ;0x1c61:   11 6d 01  ".m."  
    ADD HL,DE                         ;0x1c64:   19  "." 
    DEC B                             ;0x1c65:   05  "." 
;--------------------------------------
C_1C66:                               ; XREF: 0x1C11 
    JR z,C_1C83                       ;0x1c66:   28 1b  "(." 
;--------------------------------------
C_1C68:                               ; XREF: 0x1BF2 
    LD DE,0x16d                       ;0x1c68:   11 6d 01  ".m."  
    ADD HL,DE                         ;0x1c6b:   19  "." 
    DEC B                             ;0x1c6c:   05  "." 
    JR z,C_1C83                       ;0x1c6d:   28 14  "(." 
    LD C,1                            ;0x1c6f:   0e 01  ".."  
    LD DE,0x16e                       ;0x1c71:   11 6e 01  ".n."  
    ADD HL,DE                         ;0x1c74:   19  "." 
    DEC B                             ;0x1c75:   05  "." 
    JR z,C_1C83                       ;0x1c76:   28 0b  "(." 
    LD C,0                            ;0x1c78:   0e 00  ".."  
;--------------------------------------
C_1C7A:                               ; XREF: 0x1C09 
    LD DE,0x16d                       ;0x1c7a:   11 6d 01  ".m."  
    ADD HL,DE                         ;0x1c7d:   19  "." 
    DEC B                             ;0x1c7e:   05  "." 
    JR z,C_1C83                       ;0x1c7f:   28 02  "(." 
    JR C_1C61                         ;0x1c81:   18 de  ".." 
;--------------------------------------
C_1C83:                               ; XREF: 0x1C66 
    LD DE,0x16d                       ;0x1c83:   11 6d 01  ".m."  
    LD A,C                            ;0x1c86:   79  "y" 
    CP 1                              ;0x1c87:   fe 01  ".." 
    CALL z,C_1CBC                     ;0x1c89:   cc bc 1c  "..." 
    SBC HL,DE                         ;0x1c8c:   ed 52  ".R" 
    LD IX,D_1F0D                      ;0x1c8e:   dd 21 0d 1f  ".!.."  
    LD A,(D_1F9C)                     ;0x1c92:   3a 9c 1f  ":.."  
    DEC A                             ;0x1c95:   3d  "=" 
    JR z,C_1CBE                       ;0x1c96:   28 26  "(&" 
    LD B,1                            ;0x1c98:   06 01  ".."  
;--------------------------------------
C_1C9A:                               ; XREF: 0x1CAD 
    LD A,B                            ;0x1c9a:   78  "x" 
;--------------------------------------
C_1C9B:                               ; XREF: 0x1C25 
    CP 2                              ;0x1c9b:   fe 02  ".." 
    JR z,C_1CB1                       ;0x1c9d:   28 12  "(." 
;--------------------------------------
C_1C9F:                               ; XREF: 0x1CB4 
    LD A,(IX+0)                       ;0x1c9f:   dd 7e 00  ".~." 
;--------------------------------------
C_1CA2:                               ; XREF: 0x1CBA 
    LD E,A                            ;0x1ca2:   5f  "_" 
    LD D,0                            ;0x1ca3:   16 00  ".."  
    ADD HL,DE                         ;0x1ca5:   19  "." 
    INC IX                            ;0x1ca6:   dd 23  ".#" 
    INC B                             ;0x1ca8:   04  "." 
    LD A,(D_1F9C)                     ;0x1ca9:   3a 9c 1f  ":.."  
    CP B                              ;0x1cac:   b8  "." 
    JR nz,C_1C9A                      ;0x1cad:   20 eb  " ." 
    JR C_1CBE                         ;0x1caf:   18 0d  ".." 
;--------------------------------------
C_1CB1:                               ; XREF: 0x1C9D 
    LD A,C                            ;0x1cb1:   79  "y" 
    CP 0                              ;0x1cb2:   fe 00  ".." 
    JR z,C_1C9F                       ;0x1cb4:   28 e9  "(." 
    LD A,(IX+0)                       ;0x1cb6:   dd 7e 00  ".~." 
    INC A                             ;0x1cb9:   3c  "<" 
    JR C_1CA2                         ;0x1cba:   18 e6  ".." 
;--------------------------------------
C_1CBC:                               ; XREF: 0x1C89 
    INC DE                            ;0x1cbc:   13  "." 
    RET                               ;0x1cbd:   c9  "." 
;--------------------------------------
C_1CBE:                               ; XREF: 0x1C96 
    LD A,(D_1F9D)                     ;0x1cbe:   3a 9d 1f  ":.."  
    LD E,A                            ;0x1cc1:   5f  "_" 
    LD D,0                            ;0x1cc2:   16 00  ".."  
    ADD HL,DE                         ;0x1cc4:   19  "." 
    LD (D_1D28),HL                    ;0x1cc5:   22 28 1d  ""(."  
;--------------------------------------
C_1CC8:                               ; XREF: 0x1C53 
    LD A,(D_1E55)                     ;0x1cc8:   3a 55 1e  ":U."  
    CP 0                              ;0x1ccb:   fe 00  ".." 
    JR z,SET_DATE_TIME                ;0x1ccd:   28 0d  "(." 
    LD DE,ANYKEY_TIME_MSG             ;0x1ccf:   11 09 1d  "..."   - References: "Press any key to set time "
    LD C,9                            ;0x1cd2:   0e 09  ".."  
    CALL CPM_BDOS                     ;0x1cd4:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD C,1                            ;0x1cd7:   0e 01  ".."  
    CALL CPM_BDOS                     ;0x1cd9:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
;--------------------------------------
SET_DATE_TIME:                        ; XREF: 0x1CCD 
    LD DE,D_1D28                      ;0x1cdc:   11 28 1d  ".(."  
    LD C,0x68                         ;0x1cdf:   0e 68  ".h"  
    CALL CPM_BDOS                     ;0x1ce1:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD A,(D_1E55)                     ;0x1ce4:   3a 55 1e  ":U."  
    CP 0                              ;0x1ce7:   fe 00  ".." 
    JR z,C_1CFB                       ;0x1ce9:   28 10  "(." 
    LD DE,D_1FA0                      ;0x1ceb:   11 a0 1f  "..."  
    LD C,0x31                         ;0x1cee:   0e 31  ".1"  
    CALL CPM_BDOS                     ;0x1cf0:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD DE,D_1D01                      ;0x1cf3:   11 01 1d  "..."  
    LD C,0x32                         ;0x1cf6:   0e 32  ".2"  
    CALL CPM_BDOS                     ;0x1cf8:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
;--------------------------------------
C_1CFB:                               ; XREF: 0x1CE9 
    LD DE,CRLF_ALT_2                  ;0x1cfb:   11 24 1d  ".$."  
    JP PRINT_STRING_MISC              ;0x1cfe:   c3 09 16  "..." 
;--------------------------------------
D_1D01:                               ; XREF: 0x1CF3 
    DEFB 0x1a                         ;0x1d01:   0x1a
    DEFB 0x0                          ;0x1d02:   0x0
    DEFB 0xff                         ;0x1d03:   0xff
    DEFB 0x0                          ;0x1d04:   0x0
    DEFB 0x0                          ;0x1d05:   0x0
    DEFB 0x0                          ;0x1d06:   0x0
    DEFB 0x0                          ;0x1d07:   0x0
    DEFB 0x0                          ;0x1d08:   0x0
;--------------------------------------
ANYKEY_TIME_MSG:                      ; XREF: 0x1CCF 
    DEFB "Press any key to set time ", 0x24  ;0x1d09:   0x1d09 to 0x1d26
;--------------------------------------
CRLF_ALT_2:                           ; XREF: 0x1CFB 
    DEFB 0xd                          ;0x1d24:   
    DEFB 0xa                          ;0x1d25:   0xa
    DEFB 0x24                         ;0x1d26:   
;--------------------------------------
D_1D27:                               ; XREF: 0x1D64 0x1DC6 0x1C4E 
    DEFB 0x0                          ;0x1d27:   
;--------------------------------------
D_1D28:                               ; XREF: 0x1CDC 0x1CC5 0x1BAE 
    DEFB 0x0                          ;0x1d28:   0x0
    DEFB 0x0                          ;0x1d29:   0x0
;--------------------------------------
D_1D2A:                               ; XREF: 0x1E25 
    DEFB 0x0                          ;0x1d2a:   0x0
;--------------------------------------
D_1D2B:                               ; XREF: 0x1E2E 
    DEFB 0x0                          ;0x1d2b:   0x0
;--------------------------------------
ENTER_DATE_HELP_MSG:                  ; XREF: 0x1D67 
    DEFB "Enter date as mm/dd/yy : ", 0x24  ;0x1d2c:   0x1d2c to 0x1d48
;--------------------------------------
ENTER_TIME_HELP_MSG:                  ; XREF: 0x1DDF 
    DEFB "Enter time as hh:mm:ss : ", 0x24  ;0x1d46:   0x1d46 to 0x1d62
    DEFB 0x0                          ;0x1d60:   
    DEFB 0x0                          ;0x1d61:   
;--------------------------------------
C_1D62:                               ; XREF: 0x1C48 
    LD A,0                            ;0x1d62:   3e 00  ">."  
    LD (D_1D27),A                     ;0x1d64:   32 27 1d  "2'."  
    LD DE,ENTER_DATE_HELP_MSG         ;0x1d67:   11 2c 1d  ".,."   - References: "Enter date as mm/dd/yy : "
;--------------------------------------
C_1D6A:                               ; XREF: 0x1D44 
    CALL 0x949                        ;0x1d6a:   cd 49 09  ".I." 
    CALL 0x94e                        ;0x1d6d:   cd 4e 09  ".N." 
    CALL 0x9f6                        ;0x1d70:   cd f6 09  "..." 
    LD A,(HL)                         ;0x1d73:   7e  "~" 
    OR A                              ;0x1d74:   b7  "." 
    RET z                             ;0x1d75:   c8  "." 
    CALL C_1DCA                       ;0x1d76:   cd ca 1d  "..." 
    INC C                             ;0x1d79:   0c  "." 
    DEC C                             ;0x1d7a:   0d  "." 
    JP z,C_1BDF                       ;0x1d7b:   ca df 1b  "..." 
;--------------------------------------
C_1D7E:                               ; XREF: 0x1D42 
    LD (D_1F9C),A                     ;0x1d7e:   32 9c 1f  "2.."  
    INC HL                            ;0x1d81:   23  "#" 
    LD A,(HL)                         ;0x1d82:   7e  "~" 
    CP 0x2f                           ;0x1d83:   fe 2f  "./" 
    JP nz,C_1BDF                      ;0x1d85:   c2 df 1b  "..." 
    INC HL                            ;0x1d88:   23  "#" 
    CALL C_1DCA                       ;0x1d89:   cd ca 1d  "..." 
;--------------------------------------
C_1D8C:                               ; XREF: 0x1D16 
    INC C                             ;0x1d8c:   0c  "." 
    DEC C                             ;0x1d8d:   0d  "." 
;--------------------------------------
C_1D8E:                               ; XREF: 0x1D19 
    JP z,C_1BDF                       ;0x1d8e:   ca df 1b  "..." 
    LD (D_1F9D),A                     ;0x1d91:   32 9d 1f  "2.."  
    INC HL                            ;0x1d94:   23  "#" 
    LD A,(HL)                         ;0x1d95:   7e  "~" 
    CP 0x2f                           ;0x1d96:   fe 2f  "./" 
;--------------------------------------
C_1D98:                               ; XREF: 0x1D5C 
    JP nz,C_1BDF                      ;0x1d98:   c2 df 1b  "..." 
    INC HL                            ;0x1d9b:   23  "#" 
    CALL C_1DCA                       ;0x1d9c:   cd ca 1d  "..." 
    INC C                             ;0x1d9f:   0c  "." 
    DEC C                             ;0x1da0:   0d  "." 
    JP z,C_1BDF                       ;0x1da1:   ca df 1b  "..." 
    LD (D_1F9B),A                     ;0x1da4:   32 9b 1f  "2.."  
    CP 0x4e                           ;0x1da7:   fe 4e  ".N" 
    JP c,C_1BDF                       ;0x1da9:   da df 1b  "..." 
    LD A,(D_1F9C)                     ;0x1dac:   3a 9c 1f  ":.."  
    OR A                              ;0x1daf:   b7  "." 
    JP z,C_1BDF                       ;0x1db0:   ca df 1b  "..." 
;--------------------------------------
C_1DB3:                               ; XREF: 0x1D50 
    CP 13                             ;0x1db3:   fe 0d  ".." 
    JP nc,C_1BDF                      ;0x1db5:   d2 df 1b  "..." 
    LD A,(D_1F9D)                     ;0x1db8:   3a 9d 1f  ":.."  
    OR A                              ;0x1dbb:   b7  "." 
    JP z,C_1BDF                       ;0x1dbc:   ca df 1b  "..." 
    CP 0x20                           ;0x1dbf:   fe 20  ". " 
;--------------------------------------
C_1DC1:                               ; XREF: 0x1D4B 
    JP nc,C_1BDF                      ;0x1dc1:   d2 df 1b  "..." 
    LD A,1                            ;0x1dc4:   3e 01  ">."  
    LD (D_1D27),A                     ;0x1dc6:   32 27 1d  "2'."  
    RET                               ;0x1dc9:   c9  "." 
;--------------------------------------
C_1DCA:                               ; XREF: 0x1D76 
    CALL C_1E7C                       ;0x1dca:   cd 7c 1e  ".|." 
    DEC C                             ;0x1dcd:   0d  "." 
    RET z                             ;0x1dce:   c8  "." 
    CALL C_1E8A                       ;0x1dcf:   cd 8a 1e  "..." 
    LD D,A                            ;0x1dd2:   57  "W" 
    INC HL                            ;0x1dd3:   23  "#" 
    CALL C_1E7C                       ;0x1dd4:   cd 7c 1e  ".|." 
    DEC C                             ;0x1dd7:   0d  "." 
    RET z                             ;0x1dd8:   c8  "." 
    ADD A,D                           ;0x1dd9:   82  "." 
    RET                               ;0x1dda:   c9  "." 
;--------------------------------------
C_1DDB:                               ; XREF: 0x1C4B 
    XOR A                             ;0x1ddb:   af  "." 
    LD (D_1E55),A                     ;0x1ddc:   32 55 1e  "2U."  
    LD DE,ENTER_TIME_HELP_MSG         ;0x1ddf:   11 46 1d  ".F."   - References: "Enter time as hh:mm:ss : "
    CALL 0x949                        ;0x1de2:   cd 49 09  ".I." 
    CALL 0x94e                        ;0x1de5:   cd 4e 09  ".N." 
    CALL 0x9f6                        ;0x1de8:   cd f6 09  "..." 
    LD A,(HL)                         ;0x1deb:   7e  "~" 
    OR A                              ;0x1dec:   b7  "." 
    RET z                             ;0x1ded:   c8  "." 
    CALL C_1DCA                       ;0x1dee:   cd ca 1d  "..." 
    INC C                             ;0x1df1:   0c  "." 
    DEC C                             ;0x1df2:   0d  "." 
    JP z,C_1BE5                       ;0x1df3:   ca e5 1b  "..." 
    LD (D_1F9E),A                     ;0x1df6:   32 9e 1f  "2.."  
    INC HL                            ;0x1df9:   23  "#" 
    LD A,(HL)                         ;0x1dfa:   7e  "~" 
    CP 0x3a                           ;0x1dfb:   fe 3a  ".:" 
    JP nz,C_1BE5                      ;0x1dfd:   c2 e5 1b  "..." 
    INC HL                            ;0x1e00:   23  "#" 
    CALL C_1DCA                       ;0x1e01:   cd ca 1d  "..." 
    INC C                             ;0x1e04:   0c  "." 
    DEC C                             ;0x1e05:   0d  "." 
    JP z,C_1BE5                       ;0x1e06:   ca e5 1b  "..." 
    LD (D_1F9F),A                     ;0x1e09:   32 9f 1f  "2.."  
    INC HL                            ;0x1e0c:   23  "#" 
    LD A,(HL)                         ;0x1e0d:   7e  "~" 
    CP 0x3a                           ;0x1e0e:   fe 3a  ".:" 
    JP nz,C_1BE5                      ;0x1e10:   c2 e5 1b  "..." 
    INC HL                            ;0x1e13:   23  "#" 
    CALL C_1DCA                       ;0x1e14:   cd ca 1d  "..." 
    INC C                             ;0x1e17:   0c  "." 
    DEC C                             ;0x1e18:   0d  "." 
    JP z,C_1BE5                       ;0x1e19:   ca e5 1b  "..." 
    LD (D_1FA2),A                     ;0x1e1c:   32 a2 1f  "2.."  
    LD A,(D_1F9E)                     ;0x1e1f:   3a 9e 1f  ":.."  
    CALL C_1E56                       ;0x1e22:   cd 56 1e  ".V." 
    LD (D_1D2A),A                     ;0x1e25:   32 2a 1d  "2*."  
    LD A,(D_1F9F)                     ;0x1e28:   3a 9f 1f  ":.."  
    CALL C_1E56                       ;0x1e2b:   cd 56 1e  ".V." 
    LD (D_1D2B),A                     ;0x1e2e:   32 2b 1d  "2+."  
    LD A,(D_1FA2)                     ;0x1e31:   3a a2 1f  ":.."  
    CALL C_1E56                       ;0x1e34:   cd 56 1e  ".V." 
    LD (D_1FA2),A                     ;0x1e37:   32 a2 1f  "2.."  
    LD A,1                            ;0x1e3a:   3e 01  ">."  
    LD (D_1E55),A                     ;0x1e3c:   32 55 1e  "2U."  
    LD A,(D_1F9E)                     ;0x1e3f:   3a 9e 1f  ":.."  
    CP 0x19                           ;0x1e42:   fe 19  ".." 
    JP nc,C_1BE5                      ;0x1e44:   d2 e5 1b  "..." 
    LD A,(D_1F9F)                     ;0x1e47:   3a 9f 1f  ":.."  
    CP 0x3c                           ;0x1e4a:   fe 3c  ".<" 
    JP nc,C_1BE5                      ;0x1e4c:   d2 e5 1b  "..." 
    CP 0x3c                           ;0x1e4f:   fe 3c  ".<" 
    JP nc,C_1BE5                      ;0x1e51:   d2 e5 1b  "..." 
    RET                               ;0x1e54:   c9  "." 
;--------------------------------------
D_1E55:                               ; XREF: 0x1CC8 0x1DDC 0x1CE4 0x1E3C 
    DEFB 0x0                          ;0x1e55:   0x0
;--------------------------------------
C_1E56:                               ; XREF: 0x1E22 
    DEFB 0xe5                         ;0x1e56:   ('e') + 0x80
    LD D,10                           ;0x1e57:   16 0a  ".."  
    CALL C_1E6E                       ;0x1e59:   cd 6e 1e  ".n." 
    LD L,C                            ;0x1e5c:   69  "i" 
    LD D,1                            ;0x1e5d:   16 01  ".."  
    CALL C_1E6E                       ;0x1e5f:   cd 6e 1e  ".n." 
    LD A,L                            ;0x1e62:   7d  "}" 
    RLC A                             ;0x1e63:   cb 07  ".." 
    RLC A                             ;0x1e65:   cb 07  ".." 
    RLC A                             ;0x1e67:   cb 07  ".." 
    RLC A                             ;0x1e69:   cb 07  ".." 
    OR C                              ;0x1e6b:   b1  "." 
    POP HL                            ;0x1e6c:   e1  "." 
    RET                               ;0x1e6d:   c9  "." 
;--------------------------------------
C_1E6E:                               ; XREF: 0x1E59 
    LD E,0                            ;0x1e6e:   1e 00  ".."  
    LD C,0                            ;0x1e70:   0e 00  ".."  
;--------------------------------------
C_1E72:                               ; XREF: 0x1E76 
    SUB D                             ;0x1e72:   92  "." 
    JR c,C_1E78                       ;0x1e73:   38 03  "8." 
    INC C                             ;0x1e75:   0c  "." 
    JR C_1E72                         ;0x1e76:   18 fa  ".." 
;--------------------------------------
C_1E78:                               ; XREF: 0x1E73 
    ADD A,D                           ;0x1e78:   82  "." 
    PUSH AF                           ;0x1e79:   f5  "." 
    POP AF                            ;0x1e7a:   f1  "." 
    RET                               ;0x1e7b:   c9  "." 
;--------------------------------------
C_1E7C:                               ; XREF: 0x1DCA 
    LD C,1                            ;0x1e7c:   0e 01  ".."  
    LD A,(HL)                         ;0x1e7e:   7e  "~" 
    CP 0x30                           ;0x1e7f:   fe 30  ".0" 
    RET c                             ;0x1e81:   d8  "." 
    CP 0x3a                           ;0x1e82:   fe 3a  ".:" 
    RET nc                            ;0x1e84:   d0  "." 
    LD C,0                            ;0x1e85:   0e 00  ".."  
    SUB 0x30                          ;0x1e87:   d6 30  ".0" 
    RET                               ;0x1e89:   c9  "." 
;--------------------------------------
C_1E8A:                               ; XREF: 0x1DCF 
    LD B,A                            ;0x1e8a:   47  "G" 
    LD A,0                            ;0x1e8b:   3e 00  ">."  
    CP B                              ;0x1e8d:   b8  "." 
    RET z                             ;0x1e8e:   c8  "." 
;--------------------------------------
C_1E8F:                               ; XREF: 0x1E91 
    ADD A,10                          ;0x1e8f:   c6 0a  ".." 
    DJNZ C_1E8F                       ;0x1e91:   10 fc  ".." 
    RET                               ;0x1e93:   c9  "." 
;--------------------------------------
GET_DATE_TIME:                        ; XREF: 0x1BA9 
    LD C,0x69                         ;0x1e94:   0e 69  ".i"  
    LD DE,D_1FC7                      ;0x1e96:   11 c7 1f  "..."  
    CALL CPM_BDOS                     ;0x1e99:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    PUSH AF                           ;0x1e9c:   f5  "." 
    LD DE,IT_IS_STR                   ;0x1e9d:   11 cb 1f  "..."   - References: "It is "
    CALL PRINT_STRING_MISC            ;0x1ea0:   cd 09 16  "..." 
    LD HL,(D_1FC7)                    ;0x1ea3:   2a c7 1f  "*.."  
    LD C,0                            ;0x1ea6:   0e 00  ".."  
    LD B,0                            ;0x1ea8:   06 00  ".."  
;--------------------------------------
C_1EAA:                               ; XREF: 0x1EDD 
    LD (D_1F99),HL                    ;0x1eaa:   22 99 1f  "".."  
    LD DE,0x16d                       ;0x1ead:   11 6d 01  ".m."  
    SBC HL,DE                         ;0x1eb0:   ed 52  ".R" 
    JR c,C_1EDF                       ;0x1eb2:   38 2b  "8+" 
    INC B                             ;0x1eb4:   04  "." 
    LD (D_1F99),HL                    ;0x1eb5:   22 99 1f  "".."  
    LD DE,0x16d                       ;0x1eb8:   11 6d 01  ".m."  
    SBC HL,DE                         ;0x1ebb:   ed 52  ".R" 
    JR c,C_1EDF                       ;0x1ebd:   38 20  "8 " 
    LD C,1                            ;0x1ebf:   0e 01  ".."  
    INC B                             ;0x1ec1:   04  "." 
    LD (D_1F99),HL                    ;0x1ec2:   22 99 1f  "".."  
    LD DE,0x16e                       ;0x1ec5:   11 6e 01  ".n."  
    SBC HL,DE                         ;0x1ec8:   ed 52  ".R" 
    JR c,C_1EDF                       ;0x1eca:   38 13  "8." 
    LD C,0                            ;0x1ecc:   0e 00  ".."  
    INC B                             ;0x1ece:   04  "." 
    LD (D_1F99),HL                    ;0x1ecf:   22 99 1f  "".."  
    LD DE,0x16d                       ;0x1ed2:   11 6d 01  ".m."  
    SBC HL,DE                         ;0x1ed5:   ed 52  ".R" 
    JR c,C_1EDF                       ;0x1ed7:   38 06  "8." 
    LD (D_1F99),HL                    ;0x1ed9:   22 99 1f  "".."  
    INC B                             ;0x1edc:   04  "." 
    JR C_1EAA                         ;0x1edd:   18 cb  ".." 
;--------------------------------------
C_1EDF:                               ; XREF: 0x1EB2 
    LD A,B                            ;0x1edf:   78  "x" 
    LD (D_1F9B),A                     ;0x1ee0:   32 9b 1f  "2.."  
    LD HL,(D_1F99)                    ;0x1ee3:   2a 99 1f  "*.."  
    LD IX,D_1F0D                      ;0x1ee6:   dd 21 0d 1f  ".!.."  
    LD B,1                            ;0x1eea:   06 01  ".."  
;--------------------------------------
C_1EEC:                               ; XREF: 0x1F01 
    LD A,B                            ;0x1eec:   78  "x" 
    CP 2                              ;0x1eed:   fe 02  ".." 
    JR z,C_1F03                       ;0x1eef:   28 12  "(." 
;--------------------------------------
C_1EF1:                               ; XREF: 0x1F05 
    LD A,(IX+0)                       ;0x1ef1:   dd 7e 00  ".~." 
;--------------------------------------
C_1EF4:                               ; XREF: 0x1F0B 
    LD (D_1F99),HL                    ;0x1ef4:   22 99 1f  "".."  
    LD E,A                            ;0x1ef7:   5f  "_" 
    LD D,0                            ;0x1ef8:   16 00  ".."  
    SBC HL,DE                         ;0x1efa:   ed 52  ".R" 
    JR c,C_1F19                       ;0x1efc:   38 1b  "8." 
    INC B                             ;0x1efe:   04  "." 
    INC IX                            ;0x1eff:   dd 23  ".#" 
    JR C_1EEC                         ;0x1f01:   18 e9  ".." 
;--------------------------------------
C_1F03:                               ; XREF: 0x1EEF 
    LD A,C                            ;0x1f03:   79  "y" 
    OR A                              ;0x1f04:   b7  "." 
    JR z,C_1EF1                       ;0x1f05:   28 ea  "(." 
    LD A,(IX+0)                       ;0x1f07:   dd 7e 00  ".~." 
    INC A                             ;0x1f0a:   3c  "<" 
    JR C_1EF4                         ;0x1f0b:   18 e7  ".." 
;--------------------------------------
D_1F0D:                               ; XREF: 0x1C8E 0x1EE6 
    DEFB 0x1f                         ;0x1f0d:   0x1f
    DEFB 0x1c                         ;0x1f0e:   0x1c
    DEFB 0x1f                         ;0x1f0f:   0x1f
    DEFB 0x1e                         ;0x1f10:   0x1e
    DEFB 0x1f                         ;0x1f11:   0x1f
    DEFB 0x1e                         ;0x1f12:   0x1e
    DEFB 0x1f                         ;0x1f13:   0x1f
    DEFB 0x1f                         ;0x1f14:   0x1f
    DEFB 0x1e                         ;0x1f15:   0x1e
    DEFB 0x1f                         ;0x1f16:   0x1f
    DEFB 0x1e                         ;0x1f17:   0x1e
    DEFB 0x1f                         ;0x1f18:   0x1f
;--------------------------------------
C_1F19:                               ; XREF: 0x1EFC 
    LD HL,(D_1F99)                    ;0x1f19:   2a 99 1f  "*.."  
    LD A,B                            ;0x1f1c:   78  "x" 
    LD (D_1F9C),A                     ;0x1f1d:   32 9c 1f  "2.."  
    INC L                             ;0x1f20:   2c  "," 
    LD A,L                            ;0x1f21:   7d  "}" 
    LD (D_1F9D),A                     ;0x1f22:   32 9d 1f  "2.."  
    LD A,(D_1F9D)                     ;0x1f25:   3a 9d 1f  ":.."  
    CALL C_1FF6                       ;0x1f28:   cd f6 1f  "..." 
    LD E,0x20                         ;0x1f2b:   1e 20  ". "  
    LD C,2                            ;0x1f2d:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x1f2f:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    CALL C_1F52                       ;0x1f32:   cd 52 1f  ".R." 
    LD E,0x20                         ;0x1f35:   1e 20  ". "  
    LD C,2                            ;0x1f37:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x1f39:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD A,(D_1F9B)                     ;0x1f3c:   3a 9b 1f  ":.."  
    LD L,A                            ;0x1f3f:   6f  "o" 
    LD H,0                            ;0x1f40:   26 00  "&."  
    LD DE,0x7ba                       ;0x1f42:   11 ba 07  "..."  
    ADD HL,DE                         ;0x1f45:   19  "." 
    CALL C_16FB                       ;0x1f46:   cd fb 16  "..." 
    LD DE,AT_STR                      ;0x1f49:   11 d2 1f  "..."   - References: " at "
    CALL PRINT_STRING_MISC            ;0x1f4c:   cd 09 16  "..." 
    JP C_1FA3                         ;0x1f4f:   c3 a3 1f  "..." 
;--------------------------------------
C_1F52:                               ; XREF: 0x1F32 
    LD HL,JAN_STR                     ;0x1f52:   21 69 1f  "!i."   - References: "Jan"
    LD A,(D_1F9C)                     ;0x1f55:   3a 9c 1f  ":.."  
    DEC A                             ;0x1f58:   3d  "=" 
    LD B,A                            ;0x1f59:   47  "G" 
    JR z,C_1F64                       ;0x1f5a:   28 08  "(." 
;--------------------------------------
C_1F5C:                               ; XREF: 0x1F60 
    LD A,(HL)                         ;0x1f5c:   7e  "~" 
    CP 0x24                           ;0x1f5d:   fe 24  ".$" 
    INC HL                            ;0x1f5f:   23  "#" 
    JR nz,C_1F5C                      ;0x1f60:   20 fa  " ." 
    DJNZ C_1F5C                       ;0x1f62:   10 f8  ".." 
;--------------------------------------
C_1F64:                               ; XREF: 0x1F5A 
    PUSH HL                           ;0x1f64:   e5  "." 
    POP DE                            ;0x1f65:   d1  "." 
    JP PRINT_STRING_MISC              ;0x1f66:   c3 09 16  "..." 
;--------------------------------------
JAN_STR:                              ; XREF: 0x1F52 
    DEFB "Jan", 0x24                  ;0x1f69:   0x1f69 to 0x1f6f
;--------------------------------------
FEB_STR:                              ; XREF: 
    DEFB "Feb", 0x24                  ;0x1f6d:   0x1f6d to 0x1f73
;--------------------------------------
MAR_STR:                              ; XREF: 
    DEFB "Mar", 0x24                  ;0x1f71:   0x1f71 to 0x1f77
;--------------------------------------
APR_STR:                              ; XREF: 
    DEFB "Apr", 0x24                  ;0x1f75:   0x1f75 to 0x1f7b
;--------------------------------------
MAY_STR:                              ; XREF: 
    DEFB "May", 0x24                  ;0x1f79:   0x1f79 to 0x1f7f
;--------------------------------------
JUN_STR:                              ; XREF: 
    DEFB "Jun", 0x24                  ;0x1f7d:   0x1f7d to 0x1f83
;--------------------------------------
JUL_STR:                              ; XREF: 
    DEFB "Jul", 0x24                  ;0x1f81:   0x1f81 to 0x1f87
;--------------------------------------
AUG_STR:                              ; XREF: 
    DEFB "Aug", 0x24                  ;0x1f85:   0x1f85 to 0x1f8b
;--------------------------------------
SEP_STR:                              ; XREF: 
    DEFB "Sep", 0x24                  ;0x1f89:   0x1f89 to 0x1f8f
;--------------------------------------
OCT_STR:                              ; XREF: 
    DEFB "Oct", 0x24                  ;0x1f8d:   0x1f8d to 0x1f93
;--------------------------------------
NOV_STR:                              ; XREF: 
    DEFB "Nov", 0x24                  ;0x1f91:   0x1f91 to 0x1f97
;--------------------------------------
DEC_STR:                              ; XREF: 
    DEFB "Dec", 0x24                  ;0x1f95:   0x1f95 to 0x1f9b
;--------------------------------------
D_1F99:                               ; XREF: 0x1EC2 0x1EE3 0x1EAA 0x1ECF 0x1EF4 0x1EB5 0x1F19 0x1ED9 
    DEFB 0x0                          ;0x1f99:   
    DEFB 0x0                          ;0x1f9a:   0x0
;--------------------------------------
D_1F9B:                               ; XREF: 0x1EE0 0x1C5B 0x1DA4 0x1F3C 
    DEFB 0x0                          ;0x1f9b:   0x0
;--------------------------------------
D_1F9C:                               ; XREF: 0x1CA9 0x1DAC 0x1C92 0x1F55 0x1F1D 0x1D7E 
    DEFB 0x0                          ;0x1f9c:   0x0
;--------------------------------------
D_1F9D:                               ; XREF: 0x1F22 0x1F25 0x1D91 0x1DB8 0x1CBE 
    DEFB 0x0                          ;0x1f9d:   0x0
;--------------------------------------
D_1F9E:                               ; XREF: 0x1E3F 0x1DF6 0x1E1F 
    DEFB 0x0                          ;0x1f9e:   0x0
;--------------------------------------
D_1F9F:                               ; XREF: 0x1E28 0x1E09 0x1E47 
    DEFB 0x0                          ;0x1f9f:   0x0
;--------------------------------------
D_1FA0:                               ; XREF: 0x1CEB 
    DEFB 0x5c                         ;0x1fa0:   "\"
    DEFB 0xff                         ;0x1fa1:   0xff
;--------------------------------------
D_1FA2:                               ; XREF: 0x1E31 0x1BB4 0x1E1C 0x1E37 
    DEFB 0x0                          ;0x1fa2:   0x0
;--------------------------------------
C_1FA3:                               ; XREF: 0x1F4F 
    LD A,(D_1FC9)                     ;0x1fa3:   3a c9 1f  ":.."  
    CALL C_1FD7                       ;0x1fa6:   cd d7 1f  "..." 
    LD E,0x3a                         ;0x1fa9:   1e 3a  ".:"  
    LD C,2                            ;0x1fab:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x1fad:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD A,(D_1FCA)                     ;0x1fb0:   3a ca 1f  ":.."  
    CALL C_1FD7                       ;0x1fb3:   cd d7 1f  "..." 
    LD E,0x3a                         ;0x1fb6:   1e 3a  ".:"  
    LD C,2                            ;0x1fb8:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x1fba:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP AF                            ;0x1fbd:   f1  "." 
    CALL C_1FD7                       ;0x1fbe:   cd d7 1f  "..." 
    LD DE,CRLFLF_STR                  ;0x1fc1:   11 b7 20  ".. "  
    JP PRINT_STRING_MISC              ;0x1fc4:   c3 09 16  "..." 
;--------------------------------------
D_1FC7:                               ; XREF: 0x1EA3 0x1E96 
    DEFB 0x0                          ;0x1fc7:   0x0
    DEFB 0x0                          ;0x1fc8:   0x0
;--------------------------------------
D_1FC9:                               ; XREF: 0x1FA3 
    DEFB 0x0                          ;0x1fc9:   0x0
;--------------------------------------
D_1FCA:                               ; XREF: 0x1FB0 
    DEFB 0x0                          ;0x1fca:   0x0
;--------------------------------------
IT_IS_STR:                            ; XREF: 0x1E9D 
    DEFB "It is ", 0x24               ;0x1fcb:   0x1fcb to 0x1fd4
;--------------------------------------
AT_STR:                               ; XREF: 0x1F49 
    DEFB " at ", 0x24                 ;0x1fd2:   0x1fd2 to 0x1fd9
;--------------------------------------
C_1FD7:                               ; XREF: 0x1FA6 
    PUSH AF                           ;0x1fd7:   f5  "." 
    AND 0xf0                          ;0x1fd8:   e6 f0  ".." 
    RRC A                             ;0x1fda:   cb 0f  ".." 
    RRC A                             ;0x1fdc:   cb 0f  ".." 
    RRC A                             ;0x1fde:   cb 0f  ".." 
    RRC A                             ;0x1fe0:   cb 0f  ".." 
    ADD A,0x30                        ;0x1fe2:   c6 30  ".0" 
    LD E,A                            ;0x1fe4:   5f  "_" 
    LD C,2                            ;0x1fe5:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x1fe7:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP AF                            ;0x1fea:   f1  "." 
    AND 15                            ;0x1feb:   e6 0f  ".." 
    ADD A,0x30                        ;0x1fed:   c6 30  ".0" 
    LD E,A                            ;0x1fef:   5f  "_" 
    LD C,2                            ;0x1ff0:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x1ff2:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    RET                               ;0x1ff5:   c9  "." 
;--------------------------------------
C_1FF6:                               ; XREF: 0x1F28 
    LD D,10                           ;0x1ff6:   16 0a  ".."  
    LD H,0                            ;0x1ff8:   26 00  "&."  
    CALL C_2001                       ;0x1ffa:   cd 01 20  ".. " 
    LD H,1                            ;0x1ffd:   26 01  "&."  
    LD D,1                            ;0x1fff:   16 01  ".."  
;--------------------------------------
C_2001:                               ; XREF: 0x1FFA 
    LD C,0                            ;0x2001:   0e 00  ".."  
;--------------------------------------
C_2003:                               ; XREF: 0x2007 
    SUB D                             ;0x2003:   92  "." 
    JR c,C_2009                       ;0x2004:   38 03  "8." 
    INC C                             ;0x2006:   0c  "." 
    JR C_2003                         ;0x2007:   18 fa  ".." 
;--------------------------------------
C_2009:                               ; XREF: 0x2004 
    ADD A,D                           ;0x2009:   82  "." 
    PUSH AF                           ;0x200a:   f5  "." 
    LD A,C                            ;0x200b:   79  "y" 
    ADD A,0x30                        ;0x200c:   c6 30  ".0" 
    PUSH AF                           ;0x200e:   f5  "." 
    CP 0x30                           ;0x200f:   fe 30  ".0" 
    JR nz,C_2017                      ;0x2011:   20 04  " ." 
    LD A,H                            ;0x2013:   7c  "|" 
    OR A                              ;0x2014:   b7  "." 
    JR z,C_2020                       ;0x2015:   28 09  "(." 
;--------------------------------------
C_2017:                               ; XREF: 0x2011 
    POP AF                            ;0x2017:   f1  "." 
    LD E,A                            ;0x2018:   5f  "_" 
    LD C,2                            ;0x2019:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x201b:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP AF                            ;0x201e:   f1  "." 
    RET                               ;0x201f:   c9  "." 
;--------------------------------------
C_2020:                               ; XREF: 0x2146 0x20BD 0x1756 
; Print a space
    LD A,0x20                         ;0x2020:   3e 20  "> "  
    LD E,A                            ;0x2022:   5f  "_" 
    LD C,2                            ;0x2023:   0e 02  ".."  
    CALL CPM_BDOS                     ;0x2025:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP AF                            ;0x2028:   f1  "." 
;--------------------------------------
C_2029:                               ; XREF: 0x12B6 
    POP AF                            ;0x2029:   f1  "." 
    RET                               ;0x202a:   c9  "." 
    LD DE,CRLF_STR                    ;0x202b:   11 b4 20  ".. "  
    LD C,9                            ;0x202e:   0e 09  ".."  
    CALL CPM_BDOS                     ;0x2030:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    LD C,15                           ;0x2033:   0e 0f  ".."  
;--------------------------------------
C_2035:                               ; XREF: 0x1FD2 
    LD B,0                            ;0x2035:   06 00  ".."  
;--------------------------------------
C_2037:                               ; XREF: 0x204B 
    PUSH BC                           ;0x2037:   c5  "." 
;--------------------------------------
CHECK_FOR_ACCESSORY_ROM:              ; XREF: 0x1FCD 
    LD HL,0xc000                      ;0x2038:   21 00 c0  "!.."  
    CALL READ_UPPER_ROM               ;0x203b:   cd 72 21  ".r!" 
    CP 0x47                           ;0x203e:   fe 47  ".G" 
    JR nz,C_2049                      ;0x2040:   20 07  " ." 
    CALL C_209D                       ;0x2042:   cd 9d 20  ".. " 
    POP BC                            ;0x2045:   c1  "." 
    LD B,1                            ;0x2046:   06 01  ".."  
    PUSH BC                           ;0x2048:   c5  "." 
;--------------------------------------
C_2049:                               ; XREF: 0x2040 
    POP BC                            ;0x2049:   c1  "." 
    DEC C                             ;0x204a:   0d  "." 
    JR nz,C_2037                      ;0x204b:   20 ea  " ." 
    LD A,B                            ;0x204d:   78  "x" 
    CP 0                              ;0x204e:   fe 00  ".." 
    JR nz,C_2058                      ;0x2050:   20 06  " ." 
    LD DE,NO_ACCESSORY_ROMS_MSG       ;0x2052:   11 f6 20  ".. "   - References: "No Accessory Roms attached."
    JP PRINT_STRING_MISC              ;0x2055:   c3 09 16  "..." 
;--------------------------------------
C_2058:                               ; XREF: 0x2050 
    LD DE,CRLF_STR                    ;0x2058:   11 b4 20  ".. "  
    LD C,9                            ;0x205b:   0e 09  ".."  
    JP PRINT_STRING_MISC              ;0x205d:   c3 09 16  "..." 
;--------------------------------------
C_2060:                               ; XREF: 0x17DA 
    LD C,15                           ;0x2060:   0e 0f  ".."  
    LD B,0                            ;0x2062:   06 00  ".."  
;--------------------------------------
C_2064:                               ; XREF: 0x2078 
    PUSH BC                           ;0x2064:   c5  "." 
    LD HL,0xc000                      ;0x2065:   21 00 c0  "!.."  
    CALL READ_UPPER_ROM               ;0x2068:   cd 72 21  ".r!" 
    CP 0x47                           ;0x206b:   fe 47  ".G" 
    JR nz,C_2076                      ;0x206d:   20 07  " ." 
    CALL C_2083                       ;0x206f:   cd 83 20  ".. " 
    POP BC                            ;0x2072:   c1  "." 
    LD B,1                            ;0x2073:   06 01  ".."  
    PUSH BC                           ;0x2075:   c5  "." 
;--------------------------------------
C_2076:                               ; XREF: 0x206D 
    POP BC                            ;0x2076:   c1  "." 
    DEC C                             ;0x2077:   0d  "." 
    JR nz,C_2064                      ;0x2078:   20 ea  " ." 
    LD A,B                            ;0x207a:   78  "x" 
    OR A                              ;0x207b:   b7  "." 
    RET z                             ;0x207c:   c8  "." 
    LD DE,CRLF_STR                    ;0x207d:   11 b4 20  ".. "  
    JP PRINT_STRING_MISC              ;0x2080:   c3 09 16  "..." 
;--------------------------------------
C_2083:                               ; XREF: 0x206F 
    PUSH BC                           ;0x2083:   c5  "." 
    CALL C_209D                       ;0x2084:   cd 9d 20  ".. " 
    POP BC                            ;0x2087:   c1  "." 
    LD HL,0xc038                      ;0x2088:   21 38 c0  "!8."  
    LD DE,0x4038                      ;0x208b:   11 38 40  ".8@"  
    LD B,0x3c                         ;0x208e:   06 3c  ".<"  
;--------------------------------------
C_2090:                               ; XREF: 0x2098 
    PUSH BC                           ;0x2090:   c5  "." 
    CALL READ_UPPER_ROM               ;0x2091:   cd 72 21  ".r!" 
    LD (DE),A                         ;0x2094:   12  "." 
    INC HL                            ;0x2095:   23  "#" 
    INC DE                            ;0x2096:   13  "." 
    POP BC                            ;0x2097:   c1  "." 
    DJNZ C_2090                       ;0x2098:   10 f6  ".." 
    JP 0x4038                         ;0x209a:   c3 38 40  ".8@" 
;--------------------------------------
C_209D:                               ; XREF: 0x2042 
    LD HL,0xc010                      ;0x209d:   21 10 c0  "!.."  
;--------------------------------------
C_20A0:                               ; XREF: 0x20B2 
    PUSH HL                           ;0x20a0:   e5  "." 
    PUSH BC                           ;0x20a1:   c5  "." 
    CALL READ_UPPER_ROM               ;0x20a2:   cd 72 21  ".r!" 
    CP 0x24                           ;0x20a5:   fe 24  ".$" 
    JR z,C_20C1                       ;0x20a7:   28 18  "(." 
    LD C,2                            ;0x20a9:   0e 02  ".."  
    LD E,A                            ;0x20ab:   5f  "_" 
    CALL CPM_BDOS                     ;0x20ac:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP BC                            ;0x20af:   c1  "." 
    POP HL                            ;0x20b0:   e1  "." 
    INC HL                            ;0x20b1:   23  "#" 
    JR C_20A0                         ;0x20b2:   18 ec  ".." 
;--------------------------------------
CRLF_STR:                             ; XREF: 0x2058 0x20E5 0x202B 0x207D 
    DEFB 0xd                          ;0x20b4:   0xd
    DEFB 0xa                          ;0x20b5:   0xa
    DEFB 0x24                         ;0x20b6:   "$"
;--------------------------------------
CRLFLF_STR:                           ; XREF: 0x1A91 0x1FC1 
    DEFB 0xd                          ;0x20b7:   0xd
    DEFB 0xa                          ;0x20b8:   0xa
    DEFB 0xa                          ;0x20b9:   0xa
    DEFB 0x24                         ;0x20ba:   "$"
;--------------------------------------
D_20BB:                               ; XREF: 
; maybe not used?
    DEFB 0x20                         ;0x20bb:   " "
    DEFB 0x20                         ;0x20bc:   " "
    DEFB 0x3a                         ;0x20bd:   ":"
    DEFB 0x20                         ;0x20be:   " "
    DEFB 0x20                         ;0x20bf:   " "
    DEFB 0x24                         ;0x20c0:   "$"
;--------------------------------------
C_20C1:                               ; XREF: 0x20A7 
    POP BC                            ;0x20c1:   c1  "." 
    POP HL                            ;0x20c2:   e1  "." 
    RET                               ;0x20c3:   c9  "." 
    LD C,15                           ;0x20c4:   0e 0f  ".."  
    LD B,0                            ;0x20c6:   06 00  ".."  
;--------------------------------------
C_20C8:                               ; XREF: 0x20E2 
    PUSH BC                           ;0x20c8:   c5  "." 
    LD HL,0xc000                      ;0x20c9:   21 00 c0  "!.."  
    LD A,C                            ;0x20cc:   79  "y" 
    LD (ROM_SLOT_NUMBER),A            ;0x20cd:   32 67 21  "2g!"  
    CALL READ_UPPER_ROM               ;0x20d0:   cd 72 21  ".r!" 
    CP 0x47                           ;0x20d3:   fe 47  ".G" 
    JP nz,C_20E0                      ;0x20d5:   c2 e0 20  ".. " 
    CALL C_2114                       ;0x20d8:   cd 14 21  "..!" 
    POP BC                            ;0x20db:   c1  "." 
    LD B,1                            ;0x20dc:   06 01  ".."  
    JR C_20E1                         ;0x20de:   18 01  ".." 
;--------------------------------------
C_20E0:                               ; XREF: 0x20D5 
    POP BC                            ;0x20e0:   c1  "." 
;--------------------------------------
C_20E1:                               ; XREF: 0x20DE 
    DEC C                             ;0x20e1:   0d  "." 
    JR nz,C_20C8                      ;0x20e2:   20 e4  " ." 
    PUSH BC                           ;0x20e4:   c5  "." 
    LD DE,CRLF_STR                    ;0x20e5:   11 b4 20  ".. "  
    CALL PRINT_STRING_MISC            ;0x20e8:   cd 09 16  "..." 
    POP BC                            ;0x20eb:   c1  "." 
    LD A,B                            ;0x20ec:   78  "x" 
    CP 0                              ;0x20ed:   fe 00  ".." 
    RET nz                            ;0x20ef:   c0  "." 
    LD DE,NO_ACCESSORY_ROMS_MSG       ;0x20f0:   11 f6 20  ".. "   - References: "No Accessory Roms attached."
    JP PRINT_STRING_MISC              ;0x20f3:   c3 09 16  "..." 
;--------------------------------------
NO_ACCESSORY_ROMS_MSG:                ; XREF: 0x20F0 0x2052 
    DEFB "No Accessory Roms attached.", 0x0d  ;0x20f6:   0x20f6 to 0x2114
    DEFB 0xa                          ;0x2112:   0xa
    DEFB 0x24                         ;0x2113:   
;--------------------------------------
C_2114:                               ; XREF: 0x20D8 
    LD HL,0xc100                      ;0x2114:   21 00 c1  "!.."  
;--------------------------------------
C_2117:                               ; XREF: 0x2140 
    CALL PREP_FOR_ROM_LOAD            ;0x2117:   cd 68 21  ".h!" 
    CP 0xff                           ;0x211a:   fe ff  ".." 
    RET z                             ;0x211c:   c8  "." 
    PUSH HL                           ;0x211d:   e5  "." 
    LD B,8                            ;0x211e:   06 08  ".."  
;--------------------------------------
C_2120:                               ; XREF: 0x2131 
    PUSH HL                           ;0x2120:   e5  "." 
    PUSH BC                           ;0x2121:   c5  "." 
    NOP                               ;0x2122:   00  "." 
    CALL PREP_FOR_ROM_LOAD            ;0x2123:   cd 68 21  ".h!" 
    NOP                               ;0x2126:   00  "." 
    NOP                               ;0x2127:   00  "." 
    LD C,2                            ;0x2128:   0e 02  ".."  
    LD E,A                            ;0x212a:   5f  "_" 
    CALL CPM_BDOS                     ;0x212b:   cd 05 00  "..." 
    ; C=Function number, DE=Argument, return varies 
    POP BC                            ;0x212e:   c1  "." 
    POP HL                            ;0x212f:   e1  "." 
    INC HL                            ;0x2130:   23  "#" 
    DJNZ C_2120                       ;0x2131:   10 ed  ".." 
    POP HL                            ;0x2133:   e1  "." 
    LD DE,0x10                        ;0x2134:   11 10 00  "..."  
    ADD HL,DE                         ;0x2137:   19  "." 
    PUSH HL                           ;0x2138:   e5  "." 
    LD DE,D_2142                      ;0x2139:   11 42 21  ".B!"  
    CALL PRINT_STRING_MISC            ;0x213c:   cd 09 16  "..." 
    POP HL                            ;0x213f:   e1  "." 
    JR C_2117                         ;0x2140:   18 d5  ".." 
;--------------------------------------
D_2142:                               ; XREF: 0x2139 
    DEFB 0x20                         ;0x2142:   " "
    DEFB 0x20                         ;0x2143:   " "
    DEFB 0x20                         ;0x2144:   " "
    DEFB 0x20                         ;0x2145:   " "
    DEFB 0x3a                         ;0x2146:   ":"
    DEFB 0x20                         ;0x2147:   " "
    DEFB 0x20                         ;0x2148:   " "
    DEFB 0x20                         ;0x2149:   " "
    DEFB 0x24                         ;0x214a:   "$"
;--------------------------------------
C_214B:                               ; XREF: 0x17DD 
    LD C,15                           ;0x214b:   0e 0f  ".."  
    LD HL,0xc000                      ;0x214d:   21 00 c0  "!.."  
;--------------------------------------
C_2150:                               ; XREF: 0x2158 
    CALL READ_UPPER_ROM               ;0x2150:   cd 72 21  ".r!" 
    CP 0x47                           ;0x2153:   fe 47  ".G" 
    JR z,C_215B                       ;0x2155:   28 04  "(." 
    DEC C                             ;0x2157:   0d  "." 
    JR nz,C_2150                      ;0x2158:   20 f6  " ." 
    RET                               ;0x215a:   c9  "." 
;--------------------------------------
C_215B:                               ; XREF: 0x2155 
    LD A,0xc3                         ;0x215b:   3e c3  ">."  
    LD HL,SCAN_FOR_ACCESSORY_ROMS     ;0x215d:   21 8e 21  "!.!"  
    LD (0x5bc),A                      ;0x2160:   32 bc 05  "2.."  
    LD (0x5bd),HL                     ;0x2163:   22 bd 05  "".."  
;--------------------------------------
C_2166:                               ; XREF: 0x2144 
    RET                               ;0x2166:   c9  "." 
;--------------------------------------
ROM_SLOT_NUMBER:                      ; XREF: 0x21A1 0x21A5 0x2228 0x2169 0x20CD 0x2191 
    DEFB 0x0                          ;0x2167:   0x0
;--------------------------------------
PREP_FOR_ROM_LOAD:                    ; XREF: 0x2117 
    PUSH BC                           ;0x2168:   c5  "." 
    LD A,(ROM_SLOT_NUMBER)            ;0x2169:   3a 67 21  ":g!"  
    LD C,A                            ;0x216c:   4f  "O" 
    CALL READ_UPPER_ROM               ;0x216d:   cd 72 21  ".r!" 
    POP BC                            ;0x2170:   c1  "." 
    RET                               ;0x2171:   c9  "." 
;--------------------------------------
READ_UPPER_ROM:                       ; XREF: 0x203B 
; byte = read_upper_rom(rom_number=C, address=HL).
    DI                                ;0x2172:   f3  "." 
    PUSH BC                           ;0x2173:   c5  "." 
    EX AF,AF'                         ;0x2174:   08  "." 
    EXX                               ;0x2175:   d9  "." 
    LD A,C                            ;0x2176:   79  "y" 
    RES 3,C                           ;0x2177:   cb 99  ".." 
    OUT (C),C                         ;0x2179:   ed 49  ".I" 
    EXX                               ;0x217b:   d9  "." 
    EX AF,AF'                         ;0x217c:   08  "." 
    LD B,0xdf                         ;0x217d:   06 df  ".."  
    OUT (C),C                         ;0x217f:   ed 49  ".I" 
    LD A,(HL)                         ;0x2181:   7e  "~" 
    EX AF,AF'                         ;0x2182:   08  "." 
    EXX                               ;0x2183:   d9  "." 
    LD A,C                            ;0x2184:   79  "y" 
    SET 3,C                           ;0x2185:   cb d9  ".." 
    OUT (C),C                         ;0x2187:   ed 49  ".I" 
    EXX                               ;0x2189:   d9  "." 
    EX AF,AF'                         ;0x218a:   08  "." 
    EI                                ;0x218b:   fb  "." 
    POP BC                            ;0x218c:   c1  "." 
    RET                               ;0x218d:   c9  "." 
;--------------------------------------
SCAN_FOR_ACCESSORY_ROMS:              ; XREF: 0x215D 
; This starts at ROM 15 and works down the list
    PUSH HL                           ;0x218e:   e5  "." 
    LD A,15                           ;0x218f:   3e 0f  ">."  
    LD (ROM_SLOT_NUMBER),A            ;0x2191:   32 67 21  "2g!"  
;--------------------------------------
CHECK_FOR_GRAD_ACCESSORY_ROM:         ; XREF: 0x21A9 
; This checks that the ROM starts with the letter G (0x47)
    LD HL,0xc000                      ;0x2194:   21 00 c0  "!.."  
    CALL PREP_FOR_ROM_LOAD            ;0x2197:   cd 68 21  ".h!" 
    CP 0x47                           ;0x219a:   fe 47  ".G" 
    JR nz,DEC_ROM_NUMBER              ;0x219c:   20 03  " ." 
    CALL LOAD_ROM_INIT_CODE           ;0x219e:   cd b2 21  "..!" 
;--------------------------------------
DEC_ROM_NUMBER:                       ; XREF: 0x219C 
    LD A,(ROM_SLOT_NUMBER)            ;0x21a1:   3a 67 21  ":g!"  
    DEC A                             ;0x21a4:   3d  "=" 
    LD (ROM_SLOT_NUMBER),A            ;0x21a5:   32 67 21  "2g!"  
    OR A                              ;0x21a8:   b7  "." 
    JR nz,CHECK_FOR_GRAD_ACCESSORY_ROM           ;0x21a9:   20 e9  " ." 
    LD DE,0xdae                       ;0x21ab:   11 ae 0d  "..."  
    POP HL                            ;0x21ae:   e1  "." 
    JP 0x5bf                          ;0x21af:   c3 bf 05  "..." 
;--------------------------------------
LOAD_ROM_INIT_CODE:                   ; XREF: 0x219E 
    LD HL,0xc070                      ;0x21b2:   21 70 c0  "!p."  
    LD DE,0x3f70                      ;0x21b5:   11 70 3f  ".p?"  
    LD BC,0x200                       ;0x21b8:   01 00 02  "..."  
;--------------------------------------
COPY_INIT_CODE:                       ; XREF: 0x21C4 
    CALL PREP_FOR_ROM_LOAD            ;0x21bb:   cd 68 21  ".h!" 
    LD (DE),A                         ;0x21be:   12  "." 
    INC DE                            ;0x21bf:   13  "." 
    INC HL                            ;0x21c0:   23  "#" 
    DEC BC                            ;0x21c1:   0b  "." 
    LD A,C                            ;0x21c2:   79  "y" 
    OR B                              ;0x21c3:   b0  "." 
    JR nz,COPY_INIT_CODE              ;0x21c4:   20 f5  " ." 
;--------------------------------------
FIND_ENTRY:                           ; XREF: 
; 0xDAE is a buffer holding the name being searched for, ie a program in the accessory ROM. The SEARCH_ROM_DIRECTORY return 0xFE if not found.
    LD HL,0x4000                      ;0x21c6:   21 00 40  "!.@"  
    LD DE,0xdae                       ;0x21c9:   11 ae 0d  "..."  
    LD B,0                            ;0x21cc:   06 00  ".."  
    CALL SEARCH_ROM_DIRECTORY           ;0x21ce:   cd 2e 22  ".."" 
    CP 0xfe                           ;0x21d1:   fe fe  ".." 
    RET z                             ;0x21d3:   c8  "." 
    PUSH AF                           ;0x21d4:   f5  "." 
    LD C,0                            ;0x21d5:   0e 00  ".."  
    LD HL,0xdae                       ;0x21d7:   21 ae 0d  "!.."  
    CALL SKIP_TO_END_OF_NAME           ;0x21da:   cd ec 21  "..!" 
    POP AF                            ;0x21dd:   f1  "." 
    PUSH AF                           ;0x21de:   f5  "." 
    PUSH BC                           ;0x21df:   c5  "." 
    CALL C_21F7                       ;0x21e0:   cd f7 21  "..!" 
    LD A,(HL)                         ;0x21e3:   7e  "~" 
    POP BC                            ;0x21e4:   c1  "." 
    CP C                              ;0x21e5:   b9  "." 
    JR z,MAKE_JP_CODE                 ;0x21e6:   28 1d  "(." 
    POP AF                            ;0x21e8:   f1  "." 
    LD A,0xfe                         ;0x21e9:   3e fe  ">."  
    RET                               ;0x21eb:   c9  "." 
;--------------------------------------
SKIP_TO_END_OF_NAME:                  ; XREF: 0x21DA 
    LD A,(HL)                         ;0x21ec:   7e  "~" 
    CP 0x20                           ;0x21ed:   fe 20  ". " 
    RET z                             ;0x21ef:   c8  "." 
    CP 0                              ;0x21f0:   fe 00  ".." 
    RET z                             ;0x21f2:   c8  "." 
    INC HL                            ;0x21f3:   23  "#" 
    INC C                             ;0x21f4:   0c  "." 
    JR SKIP_TO_END_OF_NAME            ;0x21f5:   18 f5  ".." 
;--------------------------------------
C_21F7:                               ; XREF: 0x21E0 
    LD HL,0x400d                      ;0x21f7:   21 0d 40  "!.@"  
    LD DE,0x10                        ;0x21fa:   11 10 00  "..."  
    LD B,A                            ;0x21fd:   47  "G" 
    CP 0                              ;0x21fe:   fe 00  ".." 
    RET z                             ;0x2200:   c8  "." 
;--------------------------------------
C_2201:                               ; XREF: 0x2202 
    ADD HL,DE                         ;0x2201:   19  "." 
    DJNZ C_2201                       ;0x2202:   10 fd  ".." 
    RET                               ;0x2204:   c9  "." 
;--------------------------------------
MAKE_JP_CODE:                         ; XREF: 0x21E6 
    POP AF                            ;0x2205:   f1  "." 
    LD (0x5000),A                     ;0x2206:   32 00 50  "2.P"  
    LD A,0xc3                         ;0x2209:   3e c3  ">."  
    LD HL,C_2217                      ;0x220b:   21 17 22  "!.""  
    LD (0x913),A                      ;0x220e:   32 13 09  "2.."  
    LD (0x914),HL                     ;0x2211:   22 14 09  "".."  
    JP 0x889                          ;0x2214:   c3 89 08  "..." 
;--------------------------------------
C_2217:                               ; XREF: 0x220B 
    LD A,(0x5000)                     ;0x2217:   3a 00 50  ":.P"  
    LD HL,0x4009                      ;0x221a:   21 09 40  "!.@"  
    LD DE,0x10                        ;0x221d:   11 10 00  "..."  
    LD B,A                            ;0x2220:   47  "G" 
    CP 0                              ;0x2221:   fe 00  ".." 
    JR z,C_2228                       ;0x2223:   28 03  "(." 
;--------------------------------------
C_2225:                               ; XREF: 0x2226 
    ADD HL,DE                         ;0x2225:   19  "." 
    DJNZ C_2225                       ;0x2226:   10 fd  ".." 
;--------------------------------------
C_2228:                               ; XREF: 0x2223 
    LD A,(ROM_SLOT_NUMBER)            ;0x2228:   3a 67 21  ":g!"  
    JP 0x3f70                         ;0x222b:   c3 70 3f  ".p?" 
;--------------------------------------
SEARCH_ROM_DIRECTORY:                 ; XREF: 0x21CE 
; This searches the directory in the RAM image at &4000 for the asked for name and returns the entry index in A, or &FE for 'not found'.
    PUSH DE                           ;0x222e:   d5  "." 
    LD C,0                            ;0x222f:   0e 00  ".."  
    LD A,(DE)                         ;0x2231:   1a  "." 
    CP (HL)                           ;0x2232:   be  "." 
    JR z,C_224D                       ;0x2233:   28 18  "(." 
    INC HL                            ;0x2235:   23  "#" 
;--------------------------------------
SKIP_OVER_SPACES:                     ; XREF: 0x223A 
    LD A,0x20                         ;0x2236:   3e 20  "> "  
    CP (HL)                           ;0x2238:   be  "." 
    INC HL                            ;0x2239:   23  "#" 
    JR nz,SKIP_OVER_SPACES            ;0x223a:   20 fa  " ." 
;--------------------------------------
SKIP_TO_NEXT_COMMAND:                 ; XREF: 0x2240 
    LD A,0xfe                         ;0x223c:   3e fe  ">."  
    CP (HL)                           ;0x223e:   be  "." 
    INC HL                            ;0x223f:   23  "#" 
    JR nz,SKIP_TO_NEXT_COMMAND           ;0x2240:   20 fa  " ." 
    LD C,0                            ;0x2242:   0e 00  ".."  
    INC B                             ;0x2244:   04  "." 
    POP DE                            ;0x2245:   d1  "." 
    LD A,(HL)                         ;0x2246:   7e  "~" 
    CP 0xff                           ;0x2247:   fe ff  ".." 
    JR z,NOT_FOUND_IN_ROM             ;0x2249:   28 13  "(." 
    JR SEARCH_ROM_DIRECTORY           ;0x224b:   18 e1  ".." 
;--------------------------------------
C_224D:                               ; XREF: 0x2233 
    INC C                             ;0x224d:   0c  "." 
    INC DE                            ;0x224e:   13  "." 
    INC HL                            ;0x224f:   23  "#" 
    LD A,(HL)                         ;0x2250:   7e  "~" 
    CP 0x20                           ;0x2251:   fe 20  ". " 
    JR z,C_225B                       ;0x2253:   28 06  "(." 
    LD A,(DE)                         ;0x2255:   1a  "." 
    CP (HL)                           ;0x2256:   be  "." 
    JR nz,SKIP_OVER_SPACES            ;0x2257:   20 dd  " ." 
    JR C_224D                         ;0x2259:   18 f2  ".." 
;--------------------------------------
C_225B:                               ; XREF: 0x2253 
    POP DE                            ;0x225b:   d1  "." 
    LD A,B                            ;0x225c:   78  "x" 
    RET                               ;0x225d:   c9  "." 
;--------------------------------------
NOT_FOUND_IN_ROM:                     ; XREF: 0x2249 
; 0xfe is the failure code, so return that.
    LD A,0xfe                         ;0x225e:   3e fe  ">."  
    RET                               ;0x2260:   c9  "." 
