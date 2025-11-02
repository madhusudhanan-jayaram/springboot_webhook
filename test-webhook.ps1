# Test script for the Spring Boot webhook
# Make sure the application is running first: mvn spring-boot:run

Write-Host "Testing webhook endpoint..." -ForegroundColor Green

# Test 1: Simple payload
Write-Host "`nTest 1: Simple event" -ForegroundColor Yellow
$response1 = Invoke-RestMethod -Uri "http://localhost:8081/webhook" -Method POST -ContentType "application/json" -Body '{"event":"test"}'
Write-Host "Response: $response1"

# Test 2: Complex payload
Write-Host "`nTest 2: Complex event" -ForegroundColor Yellow
$complexPayload = @{
    event = "user_signup"
    user = @{
        id = 12345
        name = "John Doe"
        email = "john@example.com"
    }
    timestamp = Get-Date -Format "yyyy-MM-ddTHH:mm:ssZ"
    metadata = @{
        source = "web"
        ip = "192.168.1.1"
    }
} | ConvertTo-Json -Depth 3

try {
    $response2 = Invoke-RestMethod -Uri "http://localhost:8081/webhook" -Method POST -ContentType "application/json" -Body $complexPayload
    Write-Host "Response: $response2"
} catch {
    Write-Host "Error: $_" -ForegroundColor Red
    Write-Host "Make sure the Spring Boot app is running on port 8081" -ForegroundColor Red
}

Write-Host "`nDone! Check the Spring Boot console for logged payloads." -ForegroundColor Green