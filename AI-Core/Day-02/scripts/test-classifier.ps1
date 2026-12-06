
# Day-02: Support Ticket Classifier
# Compare Zero-Shot and Few-Shot Prompting

# Ollama API configuration
$apiUrl = "http://localhost:11434/api/generate"
$model = "llama3.2"

# Model settings
$temperature = 0
$stream = $false






# Five test tickets with reference labels
$tickets = @(
    @{
        ID = "T01"
        Ticket = "I forgot my password and cannot log in, even after trying the password reset option."
        Expected = "Account Access"
    },
    @{
        ID = "T02"
        Ticket = "I was charged twice for the same subscription this month."
        Expected = "Billing"
    },
    @{
        ID = "T03"
        Ticket = "The application crashes whenever I click the upload button."
        Expected = "Technical Issue"
    },
    @{
        ID = "T04"
        Ticket = "I received a damaged product and would like my money back."
        Expected = "Refund"
    },
    @{
        ID = "T05"
        Ticket = "My order was supposed to arrive yesterday, but the tracking status hasn't changed."
        Expected = "Delivery"
    }
)





# Zero-Shot Prompt
$zeroShotPrompt = @"
You are a customer support ticket classifier.

Classify the given customer support ticket into exactly one of these categories:

1. Account Access
2. Billing
3. Technical Issue
4. Refund
5. Delivery

Return only the category name. Do not provide explanations.

Customer Ticket:
{ticket}
"@

# Few-Shot Prompt
$fewShotPrompt = @"
You are a customer support ticket classifier.

Classify the given customer support ticket into exactly one of these categories:

1. Account Access
2. Billing
3. Technical Issue
4. Refund
5. Delivery

Here are some examples:

Ticket: I keep getting an incorrect password message when trying to sign in.
Category: Account Access

Ticket: My invoice includes an unexpected extra charge.
Category: Billing

Ticket: The mobile application freezes whenever I open my profile.
Category: Technical Issue

Now classify the following ticket.

Return only the category name. Do not provide explanations.

Customer Ticket:
{ticket}
"@


# JSON Output Prompt
$jsonPrompt = @"
You are a customer support ticket classifier.

Classify the given customer support ticket into exactly one of these categories:

1. Account Access
2. Billing
3. Technical Issue
4. Refund
5. Delivery

Return the result only as a valid JSON object using this exact structure:

{
  "ticket_id": "{ticket_id}",
  "category": "category name"
}

Do not include explanations, Markdown code fences, or additional text.

Customer Ticket:
{ticket}
"@



# Function to send a prompt to Ollama
function Get-OllamaPrediction {
    param (
        [string]$prompt
    )

    $requestBody = @{
        model = $model
        prompt = $prompt
        stream = $stream
        options = @{
            temperature = $temperature
        }
    } | ConvertTo-Json -Depth 5

    $response = Invoke-RestMethod `
        -Uri $apiUrl `
        -Method Post `
        -ContentType "application/json" `
        -Body $requestBody

    return $response.response.Trim()
}




# Store classification results
$results = @()

# Test all five tickets
foreach ($item in $tickets) {

    Write-Host "`nTesting $($item.ID)..." -ForegroundColor Cyan

    # Zero-Shot prediction
    $zeroPrompt = $zeroShotPrompt.Replace("{ticket}", $item.Ticket)
    $zeroPrediction = Get-OllamaPrediction -prompt $zeroPrompt

    # Few-Shot prediction
    $fewPrompt = $fewShotPrompt.Replace("{ticket}", $item.Ticket)
    $fewPrediction = Get-OllamaPrediction -prompt $fewPrompt

    # Store results
    $results += [PSCustomObject]@{
        TicketID = $item.ID
        Expected = $item.Expected
        ZeroShot = $zeroPrediction
        FewShot = $fewPrediction
    }
}




# Calculate Zero-Shot and Few-Shot scores
$zeroScore = 0
$fewScore = 0

foreach ($result in $results) {

    # Remove category numbering before comparison
    $zeroNormalized = $result.ZeroShot.Trim() -replace '^\d+\.\s*', ''
    $fewNormalized = $result.FewShot.Trim() -replace '^\d+\.\s*', ''

    if ($zeroNormalized -eq $result.Expected) {
        $zeroScore++
    }

    if ($fewNormalized -eq $result.Expected) {
        $fewScore++
    }
}

# Display routing scores
Write-Host "`n========== ROUTING SCORES ==========" -ForegroundColor Green

Write-Host "Zero-Shot Score: $zeroScore / 5"
Write-Host "Few-Shot Score:  $fewScore / 5"





# Display detailed classification results
Write-Host "`n========== DETAILED RESULTS ==========" -ForegroundColor Cyan

$results | Format-Table TicketID, Expected, ZeroShot, FewShot -AutoSize



# JSON Template Testing
$jsonResults = @()
$validJsonCount = 0

Write-Host "`n========== JSON TEMPLATE TESTING ==========" -ForegroundColor Cyan

foreach ($item in $tickets) {

    Write-Host "`nTesting JSON for $($item.ID)..." -ForegroundColor Yellow

    # Insert ticket ID and customer ticket
    $prompt = $jsonPrompt.Replace("{ticket_id}", $item.ID)
    $prompt = $prompt.Replace("{ticket}", $item.Ticket)

    # Get model response
    $jsonResponse = Get-OllamaPrediction -prompt $prompt

    # Validate JSON response
    try {
        $parsedJson = $jsonResponse | ConvertFrom-Json -ErrorAction Stop
        $isValid = $true
        $validJsonCount++
    }
    catch {
        $isValid = $false
    }

    # Store JSON test results
    $jsonResults += [PSCustomObject]@{
        TicketID = $item.ID
        Response = $jsonResponse
        ValidJSON = $isValid
    }
}

# Display JSON validation score
Write-Host "`n========== JSON VALIDATION SCORE ==========" -ForegroundColor Green
Write-Host "Valid JSON Responses: $validJsonCount / 5"

$jsonResults | Format-Table TicketID, ValidJSON -AutoSize
