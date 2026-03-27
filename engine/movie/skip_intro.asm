; Skip intro and set default values
; Add this file and include it in main.asm

SkipIntroAndStartGame::
    ; Initialize options (text speed, battle style, etc.)
    ld a, %10100001  ; Medium text speed, shift mode, no animations
    ld [wOptions], a

    ; Set player name to "MIMI"
    ld de, wPlayerName          ; de = destination
    ld hl, DefaultPlayerName    ; hl = source
    ld bc, NAME_LENGTH
    call CopyData

    ; Set rival name to "RIVAL"
    ld de, wRivalName           ; de = destination
    ld hl, DefaultRivalName     ; hl = source
    ld bc, NAME_LENGTH
    call CopyData

    ; Initialize player ID (random)
    call Random
    ld [wPlayerID], a
    call Random
    ld [wPlayerID + 1], a

    ; Set starting money (3000)
    ld hl, wPlayerMoney
    ld a, $00
    ld [hli], a
    ld a, $30
    ld [hli], a
    ld a, $00
    ld [hl], a

    ; Set starting map to Pallet Town (player's house 2F)
    ld a, REDS_HOUSE_2F
    ld [wCurMap], a
    
    ; Initialize warp destination
    ld a, REDS_HOUSE_2F
    ld [wDestinationMap], a

    ; Set player position
    ld a, 3  ; X position
    ld [wXCoord], a
    ld a, 5  ; Y position  
    ld [wYCoord], a

    ; Initialize crucial flags
    xor a
    ld [wObtainedBadges], a
    ld [wPlayTimeHours], a
    ld [wPlayTimeMinutes], a
    ld [wPlayTimeSeconds], a
    ld [wPlayTimeFrames], a
    
    ; Mark as having received Pokédex (optional - remove if you want Oak's lab sequence)
    ; ld hl, wObtainedItemFlags
    ; set FLAG_GOT_POKEDEX, [hl]

    ret

DefaultPlayerName:
    db "MIMI@"  ; @ is the string terminator

DefaultRivalName:
    db "RIVAL@"