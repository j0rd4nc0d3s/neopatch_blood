# The code that the patch adds to the game: choice of resolution, gamma and the Video Mode menu.
#
# This file documents the "New code" parts of patch/blood3dfx.txt, which has them already assembled.
# It is not needed to build the patcher. tests/test_newcode.py assembles it (GNU as) and checks that
# the definition contains exactly this code, and that the game jumps to it.
#
# There are two zones: section .text goes at 0x114ebc (324 bytes free) and section .zone2 at 0x97fac
# (220 bytes, an unused debug function).
#
# A "level" is a resolution: 0 = 640x480, 1 = 800x600, 2 = 1024x768.
#
# Addresses are those of the game once loaded. ebx points to the start of the game's data.
.intel_syntax noprefix

# --- data of the game, from ebx ---
.set oAUTO,0x1ea3c              # 0 = resolution of the INI file. n > 0 = automatic, n-1 levels below the best
.set oMODESET,0x1eb41           # a graphics mode is set
.set oVESADONE,0x1ea5c          # the VESA modes are already listed
.set oXDIM,0x589654
.set oYDIM,0x589650
.set oMODEX,0x57c3c0            # lists of widths and heights of the Video Mode menu
.set oMODEY,0x57c7c0
.set oMODECNT,0x589640
.set oTYPE,0x1c41a0             # data of the first card, from grSstQueryHardware
.set oREV,0x1c41a8
.set oSLI,0x1c41b0

# --- code of the game ---
.set SETMODE,0xa0925            # set video mode (mode, width, height)
.set SETMODE_ALLOC,0xa0a1a      # inside it: reserve the frame buffer
.set SETMODE_END,0xa0ca9        # inside it: return
.set MAP_800,0x98894            # Glide resolution from width and height: 800 wide
.set MAP_BAD,0x988a3            #   not supported
.set MAP_OK,0x988a8             #   ebp = Glide resolution
.set POW,0xd41fa                # st(0) raised to st(1)
.set GAMEMODE,0x2382c           # change the mode of the game (mode, width, height)
.set CLICK_END,0x69cbb          # rest of the click handler of the Video Mode menu

.text
.globl zone1_end, zone2_end, fx1, fx2, fx3
.globl set_size, open_failed, map_1024, gamma, menu_list, menu_click

# --- choice of level ----------------------------------------------------------
# eax = level to open now: the best one of the card, minus the levels that failed or that the
# player went down in the menu. Changes ecx
get_level:
    call best_level
    mov ecx,[ebx+oAUTO]
    dec ecx
    sub eax,ecx
    jge 2f
    xor eax,eax
2:  ret

# eax = best level of the card. Changes ecx
# Glide does not tell the truth in "type": Voodoo 2, Banshee and Voodoo 3 say 0 (Voodoo 1). The
# revision of the chip tells them apart: Voodoo 1 < 0x80 <= Voodoo 2 < 0x1000 <= Banshee and later.
best_level:
    xor eax,eax
    inc eax                     # every card tries at least 800x600
    mov ecx,[ebx+oTYPE]
    cmp ecx,4                   # Banshee or later
    jae 3f
    cmp ecx,3                   # Voodoo 2, if Glide was told to say the real type
    je 4f
    test ecx,ecx                # Voodoo Rush: no 1024x768, and its data has another layout
    jnz 1f
    mov ecx,[ebx+oREV]
    cmp ecx,0x1000
    jae 3f
    cmp ecx,0x80                # Voodoo 1: no 1024x768
    jb 1f
4:  cmp dword ptr [ebx+oSLI],0  # Voodoo 2: only two cards reach 1024x768
    je 1f
3:  inc eax
1:  ret

get_base:
    .byte 0xbb                  # mov ebx,<start of the data>
fx3: .long 0                    # the loader of the game writes the address here
    ret

# eax = level -> ecx = width, edx = height. Changes eax
level_size:
    mov ecx,640
    mov edx,480
    test eax,eax
    jz 1f
    mov ecx,800
    mov edx,600
    dec eax
    jz 1f
    mov ecx,1024
    mov edx,768
1:  ret

# --- setting the video mode ---------------------------------------------------
# Before the frame buffer is reserved: put the size of the chosen level.
set_size:
    push ebx
    .byte 0xbb                  # mov ebx,<start of the data>
fx1: .long 0
    cmp dword ptr [ebx+oAUTO],0
    je 1f
    push ecx
    push edx
    call get_level
    call level_size
    mov [ebx+oXDIM],ecx
    mov [ebx+oYDIM],edx
    # Always reserve the size of 1024x768. The game frees and reserves this memory on every change
    # of mode. With a smaller block it fills the gap, and going back up ended in "Out of memory!".
    mov dword ptr [ebp-0x1c],1024*768
    mov dword ptr [ebp-0xc],768*16
    pop edx
    pop ecx
    pop ebx
    jmp SETMODE_ALLOC
1:  mov eax,[ebx+oYDIM]         # resolution of the INI file: as the game did
    pop ebx
    shl eax,2
    shl eax,2
    mov [ebp-0xc],eax
    jmp SETMODE_ALLOC

# Glide could not open the mode: try one level lower.
open_failed:
    push ebx
    .byte 0xbb                  # mov ebx,<start of the data>
fx2: .long 0
    cmp dword ptr [ebx+oAUTO],0
    je 1f
    call get_level
    test eax,eax
    jz 1f                       # it was 640x480: give up
    inc dword ptr [ebx+oAUTO]
    and dword ptr [ebx+oMODESET],0      # or the game could believe that it has nothing to do
    pop ebx
    movzx eax,byte ptr [ebp-4]
    mov edx,[ebp-0x18]
    mov ebx,[ebp-0x14]
    call SETMODE
    mov [ebp-0x10],eax
    jmp SETMODE_END
1:  pop ebx
    mov dword ptr [ebp-0x10],-1
    jmp SETMODE_END

# ebx = width, esi = height -> ebp = Glide resolution. The game did not know 1024x768 (0xc).
map_1024:
    cmp ebx,800
    je MAP_800
    cmp ebx,1024
    jne MAP_BAD
    cmp esi,768
    jne MAP_BAD
    mov ebp,0xc
    jmp MAP_OK
zone1_end:

.section .zone2,"ax"

# --- gamma ----------------------------------------------------------------------
# st = 255 * (i/255)^gamma. The game worked out i^gamma, so most of the table was at the maximum.
gamma:
    fild dword ptr [esp+0xc]
    push 0x437f0000             # 255.0
    fdiv dword ptr [esp]
    call POW
    fmul dword ptr [esp]
    add esp,4
    ret

# --- Video Mode menu ------------------------------------------------------------
# The list has the levels of this card, not the modes of the 2D card.
menu_list:
    pushad
    call get_base
    call best_level
    lea esi,[eax+1]
    mov [ebx+oMODECNT],esi
1:  dec esi
    js 2f
    mov eax,esi
    call level_size
    mov [ebx+esi*4+oMODEX],ecx
    mov [ebx+esi*4+oMODEY],edx
    jmp 1b
2:  popad
    ret

# Click on the list. [eax+0x30] = position; the last one is "Automatic (maximum)".
menu_click:
    push ebx
    push ecx
    push edx
    push esi
    push edi
    mov esi,[eax+0x30]
    call get_base
    call best_level
    inc eax
    sub eax,esi                 # levels below the best, plus 1
    jg 1f
    mov eax,1                   # automatic
1:  mov [ebx+oAUTO],eax
    mov byte ptr [ebx+oVESADONE],0      # the game has to list the VESA modes again
    call get_level
    call level_size
    mov ebx,edx
    mov edx,ecx
    mov eax,1
    call GAMEMODE
    jmp CLICK_END
zone2_end:
