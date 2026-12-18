# Insert at 801BE730

lis r3, 0x8026
ori r3, r3, 0x5B7A # from 0x80265B7A
lbz r3, 0(r3) # load the byte at ^ into r3
mr r19, r3              # keep that player across the dice check

lis r29, 0x8018
ori r29, r29, 0x7004    # MBSaiResultGet
mtctr r29
bctrl
cmpwi r3, 0
bne og                  # dice already rolled → Bowser space, leave player alone

reroll:
lis r29, 0x8003
ori r29, r29, 0xFCD4    # frandmod
mtctr r29
li r3, 4 (0, 1, 2, 3)
bctrl
cmpw r3, r19            # don't target the player who used the orb
beq reroll

mr r29, r3
stw r3, 0(r28)          # KoopaMain keeps reading this player
b end

og:
mr r3, r19
mr r29, r3
end:
li r20, 0
li r19, 0
