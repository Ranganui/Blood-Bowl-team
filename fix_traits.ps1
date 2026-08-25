$file = "c:\Users\Rober\Downloads\Ready to print\1- WargameStuff\Terrain\Fantasy\BloodBowl\BloodBowlCards.html"
$content = [System.IO.File]::ReadAllText($file, [System.Text.Encoding]::UTF8)

# Sure Hands
$content = [regex]::Replace($content, '(text: "Lets this player re-roll a failed roll when picking the ball up off the ground \(doesn.t apply to the more careful Secure the Ball action\)\. Also, opponents can never use the Strip Ball skill to knock the ball loose from this player\.")\r?\n(\s+\},)', '$1,' + "`n" + '        imgSrc: "public/traits/T-SureHands.jpg"' + "`n" + '$2')

# Thick Skull
$content = [regex]::Replace($content, '(text: "Softens head injuries: on the Injury roll, this player is only properly Knocked Out on a natural 9 \(a roll of 8 becomes Stunned instead of Knocked Out\)\. If this player also has Stunty, that threshold drops further .+ an 8 knocks them out, and a 7 becomes Stunned\.")\r?\n(\s+\},)', '$1,' + "`n" + '        imgSrc: "public/traits/T-ThickSkull.jpg"' + "`n" + '$2')

# Juggernaut
$content = [regex]::Replace($content, "(text: `"During a Blitz Action, this player may treat any Both Down result from their blocks as a Push Back instead\. Also, while blitzing, opponents being blocked can.t use the Fend, Stand Firm, or Wrestle skills against this player\.`")\r?\n(\s+\},)", '$1,' + "`n" + '        imgSrc: "public/traits/T-Juggernaut.jpg"' + "`n" + '$2')

# Loner
$content = [regex]::Replace($content, "(text: `"Whenever this player wants to use one of the team.s re-rolls, roll a D6 first\. Only meeting or beating the listed number lets the re-roll actually apply .+ rolling below it wastes the team re-roll anyway\.`")\r?\n(\s+\},)", '$1,' + "`n" + '        imgSrc: "public/traits/T-Loner.jpg"' + "`n" + '$2')

# Dodge
$content = [regex]::Replace($content, "(text: `"Once per turn, lets this player re-roll a failed Agility roll when dodging out of a marked square\. It also softens a Stumble result against them during an opponent.s block .+ turning what would be a knock-down into a Push Back .+ unless the blocking opponent has the Tackle skill, which cancels this out\.`")\r?\n(\s+\},)", '$1,' + "`n" + '        imgSrc: "public/traits/T-Dodge.jpg"' + "`n" + '$2')

# Unsteady
$content = [regex]::Replace($content, "(text: `"This player can never declare the careful Secure the Ball action .+ meaning there.s no safer, slower option when picking up a loose ball near opponents; they always take the standard risk\.`")\r?\n(\s+\},)", '$1,' + "`n" + '        imgSrc: "public/traits/T-Unsteady.jpg"' + "`n" + '$2')

# Mighty Blow
$content = [regex]::Replace($content, "(text: `"Whenever this player knocks an opponent down during a block, they may add \+1 to either the Armour roll or the Injury roll made against that opponent .+ even if this player was also knocked down in the same block\.`")\r?\n(\s+\},)", '$1,' + "`n" + '        imgSrc: "public/traits/T-MightyBlow.jpg"' + "`n" + '$2')

[System.IO.File]::WriteAllText($file, $content, [System.Text.Encoding]::UTF8)
Write-Host "Done - replacements applied"
