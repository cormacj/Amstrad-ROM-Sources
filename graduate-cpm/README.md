# Graduate CP/M Rom

## About

Graduate Software produced a two ROM set that allowed CP/M Plus to be booted without the need for a disc.

They also created a method where additional programs could be installed as addon ROMs.

This project aims to produce a disassembly of thier code to gain a better understanding of the technology.

## Tools used

This was generated using z80-smart-disassembler, available at https://github.com/cormacj/z80-smart-disassembler

## Description of Files

**README.md** - This file

**amstrad-labels.txt** - A list of descriptive code labels with thier locations and definitions for BIOS calls. (used with the disassembler)

**CPM1-rom-template.txt** - A list of locations of strings, data area and other fixups as needed. (used with the disassembler)

**CPM1-rom-details.txt** - The list of commands that the ROM provides

**cpm1.asm** - The disassembled source

**builtin-source.asm** - The source for the BUILTIN commands

## The ROMs

* CPM1.rom
* CPM2.rom

## Work to be done

### BUILTIN_COMMANDS:

At 0xc300, theres a routine that copies 0x1208 bytes from 0xcdc7 to 0x1059, then jumps to an entry point there at 0x17d0

```
; HL = Source of data to relocate
LD HL,BUILTIN_COMMANDS            ;0xc300:   21 c7 cd  "!.."
; DE = Destination to copy
LD DE,0x1059                      ;0xc303:   11 59 10  ".Y."
; BC = Length to copy
LD BC,0x1208                      ;0xc306:   01 08 12  "..."
```

This code is split out into its own source file called `builtin-source.asm`

#### Identified Commands

| Command   | Source Code Label | Address | Notes |
| --------  | -------           | ------- | ------- |
| BUILTIN   | BUILTIN_CMD       | 0x11bf  | This just prints the list of builtins.|
| MODE      | MODE_CMD          | 0x1254  | Mode is set by printing `ESC 3 <mode>`. Print string is shared with the LANGUAGE command        |
| LANGUAGE  | LANGUAGE_CMD      | 0x12d3  | Language is set by printing `ESC 2 <language`  |
| HOME      | HOME_CMD          | 0x12f7  | Prints `ESC H` - Moves cursor to 0,0 |
| CLS       | CLS_CMD           | 0x1300  | Prints `ESC E ESC H` - Erase screen, Move cursor to 0,0  |
| INVERSE   | INVERSE_CMD       | 0x130b  | Prints `ESC p` |
| NORMAL    | NORMAL_CMD        | 0x1314  | Prints `ESC q` |
| PALETTE   | PALETTE_CMD       | 0x131d  | Prints `ESC c <colour number> ESC b <colour number>` - First is Background and Border colour, and second is foreground colour |
| INK       | INK_CMD           | 0x1384  | Sets the colour using a call to SCR_SET_INK (0xbc32). |
| PEN       | PEN_CMD           | 0x13cf  | Selects the pen with a call to TXT_SET_PEN (0xbb90)  |
| PAPER     | PAPER_CMD         | 0x13f7  | Select the paper nuber with a call to TXT_SET_PAPER (0xbb96) |
| BORDER    | BORDER_CMD        | 0x1434  | Sets the border colour using a call to SCR_SET_BORDER (0xbc38)  |
| KDS       | KDS_CMD           | 0x1532  | Controls the optional 8-bit printer port, if installed. It does this by patching the currently running CP/M using the same CP/M patch as documented in the KDS 8-bit printer port manual (page 3). See the [8-bit Printer Port](https://www.cpcwiki.eu/index.php/KDS_8-Bit_Printer_Port) wiki page for more details.|
| 24LINE    | DO_DISABLE_25_LINE| 0x1262  | Prints `ESC 0` - Disable the bottom status line.  |
| 25LINE    | DO_ENABLE_25_LINE  | 0x1281 | Prints `ESC 1` - Enable the botton status line. (Note needs more investigation) |

#### Unidentified Commands

| |
|--------|
DIR
TYPE
ERASE
RENAME
SHOW
DIRSYS
USER
AMSDOS
CAT
CKEY
DATE
DETAILS
EXPAND
LPRINT
NKEY
ROMCAT
SETLST
SET24X80
SIGNON
SKEY
WAIT
