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

## The ROMs

* CPM1.rom
* CPM2.rom

## Work to be done

### BUILTIN_COMMANDS:

At 0xc300, theres a routine that copies  0x1208 bytes from 0xcdc7 to 0x1059, then jumps to an entry point there at 0x17d0

I'll have to pull that data out of the rom and relocate it seperately and see whats going on in there.

Maybe I'll finally get to the mystery of what the KDS command actually does...

```
; HL = Source of data to relocate
LD HL,BUILTIN_COMMANDS            ;0xc300:   21 c7 cd  "!.."
; DE = Destination to copy
LD DE,0x1059                      ;0xc303:   11 59 10  ".Y."
; BC = Length to copy
LD BC,0x1208                      ;0xc306:   01 08 12  "..."
```
