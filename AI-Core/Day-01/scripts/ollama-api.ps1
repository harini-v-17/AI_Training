$body = @{
    model = "llama3.2"
    messages = @(
        @{
            role = "user"
            content = "Give me two tips for writing clean code."
        }
    )
    stream = $false
} | ConvertTo-Json -Depth 3

$response = Invoke-RestMethod -Uri "http://localhost:11434/api/chat" -Method Post -Body $body -ContentType "application/json"

$response.message.content