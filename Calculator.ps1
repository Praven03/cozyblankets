Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.Drawing.Drawing2D

# Create main form with gradient background
$form = New-Object System.Windows.Forms.Form
$form.Text = "✨ Modern Calculator ✨"
$form.Size = New-Object System.Drawing.Size(400, 600)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.MinimizeBox = $true
$form.BackColor = [System.Drawing.Color]::FromArgb(15, 15, 25)
$form.ForeColor = [System.Drawing.Color]::White

# Custom paint event for gradient background
$form.Add_Paint({
    param($sender, $e)
    $brush = New-Object System.Drawing.Drawing2D.LinearGradientBrush(
        [System.Drawing.Point]::Empty,
        [System.Drawing.Point]::new(0, $sender.Height),
        [System.Drawing.Color]::FromArgb(15, 15, 25),
        [System.Drawing.Color]::FromArgb(25, 20, 40)
    )
    $e.Graphics.FillRectangle($brush, $sender.ClientRectangle)
    $brush.Dispose()
})

# Title label
$titleLabel = New-Object System.Windows.Forms.Label
$titleLabel.Text = "CALCULATOR"
$titleLabel.Location = New-Object System.Drawing.Point(0, 10)
$titleLabel.Size = New-Object System.Drawing.Size(400, 30)
$titleLabel.Font = New-Object System.Drawing.Font("Segoe UI", 14, [System.Drawing.FontStyle]::Bold)
$titleLabel.ForeColor = [System.Drawing.Color]::FromArgb(100, 200, 255)
$titleLabel.TextAlign = [System.Drawing.ContentAlignment]::MiddleCenter
$form.Controls.Add($titleLabel)

# Display panel with glow effect
$displayPanel = New-Object System.Windows.Forms.Panel
$displayPanel.Location = New-Object System.Drawing.Point(30, 50)
$displayPanel.Size = New-Object System.Drawing.Size(340, 90)
$displayPanel.BackColor = [System.Drawing.Color]::FromArgb(10, 10, 15)
$displayPanel.BorderStyle = [System.Windows.Forms.BorderStyle]::None
$form.Controls.Add($displayPanel)

# Display textbox with neon effect
$display = New-Object System.Windows.Forms.TextBox
$display.Location = New-Object System.Drawing.Point(5, 5)
$display.Size = New-Object System.Drawing.Size(330, 80)
$display.Font = New-Object System.Drawing.Font("Consolas", 28, [System.Drawing.FontStyle]::Bold)
$display.TextAlign = [System.Windows.Forms.HorizontalAlignment]::Right
$display.ReadOnly = $true
$display.BackColor = [System.Drawing.Color]::FromArgb(5, 5, 10)
$display.ForeColor = [System.Drawing.Color]::FromArgb(0, 255, 150)
$display.BorderStyle = [System.Windows.Forms.BorderStyle]::None
$display.Text = "0"
$displayPanel.Controls.Add($display)

# Add glow effect to display panel
$displayPanel.Add_Paint({
    param($sender, $e)
    $pen = New-Object System.Drawing.Pen([System.Drawing.Color]::FromArgb(0, 255, 150), 2)
    $e.Graphics.DrawRectangle($pen, 0, 0, $sender.Width - 1, $sender.Height - 1)
    $pen.Dispose()
})

# Calculator state variables
$currentValue = 0
$previousValue = $null
$operation = $null
$newNumber = $true
$activeButton = $null

# Function to update display with animation
function Update-Display {
    param([string]$value)
    $display.Text = $value
    # Flash effect
    $display.ForeColor = [System.Drawing.Color]::FromArgb(255, 255, 100)
    $form.Refresh()
    Start-Sleep -Milliseconds 50
    $display.ForeColor = [System.Drawing.Color]::FromArgb(0, 255, 150)
}

# Function to animate button press
function Animate-Button {
    param($button)
    $originalColor = $button.BackColor
    $lighterColor = [System.Drawing.Color]::FromArgb(
        [Math]::Min(255, $originalColor.R + 40),
        [Math]::Min(255, $originalColor.G + 40),
        [Math]::Min(255, $originalColor.B + 40)
    )
    $button.BackColor = $lighterColor
    $form.Refresh()
    Start-Sleep -Milliseconds 100
    $button.BackColor = $originalColor
}

# Function to handle number input
function Add-Number {
    param([string]$digit)
    
    Animate-Button $this
    
    if ($newNumber) {
        $script:currentValue = $digit
        $script:newNumber = $false
    } else {
        if ($script:currentValue -eq "0") {
            $script:currentValue = $digit
        } else {
            $script:currentValue += $digit
        }
    }
    Update-Display $script:currentValue
}

# Function to handle operations
function Set-Operation {
    param([string]$op)
    
    Animate-Button $this
    
    if ($script:operation -and -not $script:newNumber) {
        Calculate-Result
    }
    
    $script:previousValue = [double]$script:currentValue
    $script:operation = $op
    $script:newNumber = $true
}

# Function to calculate result
function Calculate-Result {
    Animate-Button $this
    
    if ($script:previousValue -ne $null -and $script:operation) {
        $result = 0
        $prev = [double]$script:previousValue
        $curr = [double]$script:currentValue
        
        switch ($script:operation) {
            "+" { $result = $prev + $curr }
            "-" { $result = $prev - $curr }
            "*" { $result = $prev * $curr }
            "/" { 
                if ($curr -eq 0) {
                    Update-Display "Error"
                    $script:currentValue = 0
                    $script:previousValue = $null
                    $script:operation = $null
                    $script:newNumber = $true
                    return
                }
                $result = $prev / $curr 
            }
        }
        
        $script:currentValue = $result.ToString()
        Update-Display $script:currentValue
        $script:previousValue = $null
        $script:operation = $null
        $script:newNumber = $true
    }
}

# Function to clear calculator
function Clear-Calculator {
    Animate-Button $this
    $script:currentValue = 0
    $script:previousValue = $null
    $script:operation = $null
    $script:newNumber = $true
    Update-Display "0"
}

# Function to create beautiful styled button with rounded corners effect
function New-CalculatorButton {
    param(
        [string]$Text,
        [int]$X,
        [int]$Y,
        [int]$Width = 75,
        [int]$Height = 75,
        [System.Drawing.Color]$BackColor = [System.Drawing.Color]::FromArgb(40, 40, 55),
        [System.Drawing.Color]$ForeColor = [System.Drawing.Color]::White,
        [int]$FontSize = 18,
        [switch]$Special
    )
    
    $button = New-Object System.Windows.Forms.Button
    $button.Text = $Text
    $button.Location = New-Object System.Drawing.Point($X, $Y)
    $button.Size = New-Object System.Drawing.Size($Width, $Height)
    $button.BackColor = $BackColor
    $button.ForeColor = $ForeColor
    $button.Font = New-Object System.Drawing.Font("Segoe UI", $FontSize, [System.Drawing.FontStyle]::Bold)
    $button.FlatStyle = [System.Windows.Forms.FlatStyle]::Flat
    $button.FlatAppearance.BorderSize = 0
    $button.Cursor = [System.Windows.Forms.Cursors]::Hand
    $button.UseVisualStyleBackColor = $false
    
    # Enhanced hover effects
    $originalColor = $BackColor
    $hoverColor = [System.Drawing.Color]::FromArgb(
        [Math]::Min(255, $BackColor.R + 30),
        [Math]::Min(255, $BackColor.G + 30),
        [Math]::Min(255, $BackColor.B + 30)
    )
    
    $button.Add_MouseEnter({
        $this.BackColor = $hoverColor
        $this.Size = New-Object System.Drawing.Size($this.Width + 2, $this.Height + 2)
        $this.Location = New-Object System.Drawing.Point($this.Location.X - 1, $this.Location.Y - 1)
    })
    
    $button.Add_MouseLeave({
        $this.BackColor = $originalColor
        $this.Size = New-Object System.Drawing.Size($this.Width - 2, $this.Height - 2)
        $this.Location = New-Object System.Drawing.Point($this.Location.X + 1, $this.Location.Y + 1)
    })
    
    # Custom paint for rounded appearance
    $button.Add_Paint({
        param($sender, $e)
        $brush = New-Object System.Drawing.SolidBrush($sender.BackColor)
        $rect = New-Object System.Drawing.Rectangle(0, 0, $sender.Width, $sender.Height)
        $e.Graphics.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
        $e.Graphics.FillRectangle($brush, $rect)
        
        # Add subtle border
        $borderPen = New-Object System.Drawing.Pen(
            [System.Drawing.Color]::FromArgb(
                [Math]::Max(0, $sender.BackColor.R - 20),
                [Math]::Max(0, $sender.BackColor.G - 20),
                [Math]::Max(0, $sender.BackColor.B - 20)
            ), 1
        )
        $e.Graphics.DrawRectangle($borderPen, 0, 0, $sender.Width - 1, $sender.Height - 1)
        $borderPen.Dispose()
        $brush.Dispose()
    })
    
    return $button
}

# Create buttons with vibrant colors
$yStart = 160
$buttonSpacing = 85
$xStart = 30
$xSpacing = 85

# Row 1: Clear, Backspace, Divide, Multiply
$btnClear = New-CalculatorButton "C" ($xStart) ($yStart) `
    -BackColor ([System.Drawing.Color]::FromArgb(255, 80, 80)) `
    -ForeColor ([System.Drawing.Color]::White) -FontSize 20
$btnClear.Add_Click({ Clear-Calculator })
$form.Controls.Add($btnClear)

$btnBackspace = New-CalculatorButton "⌫" ($xStart + $xSpacing) ($yStart) `
    -BackColor ([System.Drawing.Color]::FromArgb(120, 120, 140)) `
    -ForeColor ([System.Drawing.Color]::White) -FontSize 18
$btnBackspace.Add_Click({
    Animate-Button $this
    if ($script:currentValue.Length -gt 1) {
        $script:currentValue = $script:currentValue.Substring(0, $script:currentValue.Length - 1)
    } else {
        $script:currentValue = "0"
        $script:newNumber = $true
    }
    Update-Display $script:currentValue
})
$form.Controls.Add($btnBackspace)

$btnDivide = New-CalculatorButton "÷" ($xStart + $xSpacing * 2) ($yStart) `
    -BackColor ([System.Drawing.Color]::FromArgb(255, 165, 0)) `
    -ForeColor ([System.Drawing.Color]::White) -FontSize 22
$btnDivide.Add_Click({ Set-Operation "/" })
$form.Controls.Add($btnDivide)

$btnMultiply = New-CalculatorButton "×" ($xStart + $xSpacing * 3) ($yStart) `
    -BackColor ([System.Drawing.Color]::FromArgb(255, 165, 0)) `
    -ForeColor ([System.Drawing.Color]::White) -FontSize 22
$btnMultiply.Add_Click({ Set-Operation "*" })
$form.Controls.Add($btnMultiply)

# Row 2: 7, 8, 9, Subtract
$btn7 = New-CalculatorButton "7" ($xStart) ($yStart + $buttonSpacing) `
    -BackColor ([System.Drawing.Color]::FromArgb(60, 60, 80))
$btn7.Add_Click({ Add-Number "7" })
$form.Controls.Add($btn7)

$btn8 = New-CalculatorButton "8" ($xStart + $xSpacing) ($yStart + $buttonSpacing) `
    -BackColor ([System.Drawing.Color]::FromArgb(60, 60, 80))
$btn8.Add_Click({ Add-Number "8" })
$form.Controls.Add($btn8)

$btn9 = New-CalculatorButton "9" ($xStart + $xSpacing * 2) ($yStart + $buttonSpacing) `
    -BackColor ([System.Drawing.Color]::FromArgb(60, 60, 80))
$btn9.Add_Click({ Add-Number "9" })
$form.Controls.Add($btn9)

$btnSubtract = New-CalculatorButton "−" ($xStart + $xSpacing * 3) ($yStart + $buttonSpacing) `
    -BackColor ([System.Drawing.Color]::FromArgb(255, 165, 0)) `
    -ForeColor ([System.Drawing.Color]::White) -FontSize 22
$btnSubtract.Add_Click({ Set-Operation "-" })
$form.Controls.Add($btnSubtract)

# Row 3: 4, 5, 6, Add
$btn4 = New-CalculatorButton "4" ($xStart) ($yStart + $buttonSpacing * 2) `
    -BackColor ([System.Drawing.Color]::FromArgb(60, 60, 80))
$btn4.Add_Click({ Add-Number "4" })
$form.Controls.Add($btn4)

$btn5 = New-CalculatorButton "5" ($xStart + $xSpacing) ($yStart + $buttonSpacing * 2) `
    -BackColor ([System.Drawing.Color]::FromArgb(60, 60, 80))
$btn5.Add_Click({ Add-Number "5" })
$form.Controls.Add($btn5)

$btn6 = New-CalculatorButton "6" ($xStart + $xSpacing * 2) ($yStart + $buttonSpacing * 2) `
    -BackColor ([System.Drawing.Color]::FromArgb(60, 60, 80))
$btn6.Add_Click({ Add-Number "6" })
$form.Controls.Add($btn6)

$btnAdd = New-CalculatorButton "+" ($xStart + $xSpacing * 3) ($yStart + $buttonSpacing * 2) `
    -BackColor ([System.Drawing.Color]::FromArgb(255, 165, 0)) `
    -ForeColor ([System.Drawing.Color]::White) -FontSize 22
$btnAdd.Add_Click({ Set-Operation "+" })
$form.Controls.Add($btnAdd)

# Row 4: 1, 2, 3, Equals (tall)
$btn1 = New-CalculatorButton "1" ($xStart) ($yStart + $buttonSpacing * 3) `
    -BackColor ([System.Drawing.Color]::FromArgb(60, 60, 80))
$btn1.Add_Click({ Add-Number "1" })
$form.Controls.Add($btn1)

$btn2 = New-CalculatorButton "2" ($xStart + $xSpacing) ($yStart + $buttonSpacing * 3) `
    -BackColor ([System.Drawing.Color]::FromArgb(60, 60, 80))
$btn2.Add_Click({ Add-Number "2" })
$form.Controls.Add($btn2)

$btn3 = New-CalculatorButton "3" ($xStart + $xSpacing * 2) ($yStart + $buttonSpacing * 3) `
    -BackColor ([System.Drawing.Color]::FromArgb(60, 60, 80))
$btn3.Add_Click({ Add-Number "3" })
$form.Controls.Add($btn3)

$btnEquals = New-CalculatorButton "=" ($xStart + $xSpacing * 3) ($yStart + $buttonSpacing * 3) `
    -Height 160 -BackColor ([System.Drawing.Color]::FromArgb(0, 200, 255)) `
    -ForeColor ([System.Drawing.Color]::White) -FontSize 24
$btnEquals.Add_Click({ Calculate-Result })
$form.Controls.Add($btnEquals)

# Row 5: 0 (wide), Decimal
$btn0 = New-CalculatorButton "0" ($xStart) ($yStart + $buttonSpacing * 4) `
    -Width 160 -BackColor ([System.Drawing.Color]::FromArgb(60, 60, 80))
$btn0.Add_Click({ Add-Number "0" })
$form.Controls.Add($btn0)

$btnDecimal = New-CalculatorButton "." ($xStart + $xSpacing * 2) ($yStart + $buttonSpacing * 4) `
    -BackColor ([System.Drawing.Color]::FromArgb(60, 60, 80)) -FontSize 22
$btnDecimal.Add_Click({
    Animate-Button $this
    if ($script:newNumber) {
        $script:currentValue = "0."
        $script:newNumber = $false
    } elseif ($script:currentValue -notmatch "\.") {
        $script:currentValue += "."
    }
    Update-Display $script:currentValue
})
$form.Controls.Add($btnDecimal)

# Show form
[void]$form.ShowDialog()
