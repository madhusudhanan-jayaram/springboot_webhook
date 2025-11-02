# Spring Boot Webhook Application

A comprehensive Spring Boot application that demonstrates webhook implementation with real-world examples and explanations.

## What is a Webhook? 🤔

### Simple Analogy: The Friend Phone Call Example

Imagine you have a friend traveling home:

**Traditional API (GET/POST) - You Call Your Friend:**
- **You**: *Ring ring* "Hey, have you reached home yet?"
- **Friend**: "No, still driving"
- **You**: *Call again after 30 mins* "Now?"
- **Friend**: "Still driving..."
- **You**: *Keep calling repeatedly until they're home*

**Webhook - Your Friend Calls You:**
- **Friend**: "Hey, I'll call you when I reach home, don't keep calling me!"
- **You**: "Okay, I'll wait for your call"
- **Friend**: *Reaches home* *Ring ring* "I'm home!"
- **You**: "Great! Thanks for letting me know!"

## HTTP Methods Explained 📡

### GET Request
```
YOU ----GET /api/friend/status----> FRIEND'S API
YOU <---{"status": "traveling"}---- FRIEND'S API
```
- **Purpose**: Ask for information
- **You initiate**: When you want to know something
- **Example**: "What's your current location?"

### POST Request (Regular API)
```
YOU ----POST /api/friend/message----> FRIEND'S API
     {"message": "Call me when home"}
YOU <---{"response": "Message sent"}-- FRIEND'S API
```
- **Purpose**: Send data to create/update something
- **You initiate**: When you want to send information
- **Example**: "Here's a message for you"

### Webhook (POST from External System)
```
FRIEND'S SYSTEM ----POST /webhook----> YOUR WEBHOOK
                {"event": "arrived_home", "time": "8:30 PM"}
YOUR WEBHOOK <------200 OK----------- YOUR WEBHOOK
```
- **Purpose**: Receive automatic notifications
- **They initiate**: When an event happens on their side
- **Example**: "I'm automatically telling you I arrived!"

## Webhook vs Regular API 📊

| **Regular API (You Call)** | **Webhook (They Call You)** |
|----------------------------|------------------------------|
| **Pattern**: Pull Model | **Pattern**: Push Model |
| **Initiator**: You | **Initiator**: External System |
| **Timing**: When you ask | **Timing**: When event occurs |
| **Frequency**: You keep asking | **Frequency**: Only when needed |
| **Efficiency**: Less efficient (polling) | **Efficiency**: More efficient (real-time) |
| **Example**: Checking email manually | **Example**: Email notification |

## Real-World Webhook Examples 🌍

### 1. **E-commerce: Order Processing**
```json
// When customer places order, payment system sends webhook:
POST /webhook
{
  "event": "payment.completed",
  "order_id": "12345",
  "amount": 99.99,
  "customer": {
    "email": "john@example.com",
    "name": "John Doe"
  },
  "timestamp": "2025-11-01T21:30:00Z"
}
```
**Your System**: Automatically processes order, sends confirmation email, updates inventory.

### 2. **GitHub: Code Repository**
```json
// When developer pushes code, GitHub sends webhook:
POST /webhook
{
  "event": "push",
  "repository": "myproject",
  "commits": [
    {
      "message": "Fix bug in user authentication",
      "author": "developer@company.com"
    }
  ]
}
```
**Your System**: Automatically runs tests, deploys to staging, notifies team.

### 3. **Chat Application: New Message**
```json
// When user sends message, chat service sends webhook:
POST /webhook
{
  "event": "message.received",
  "channel": "general",
  "user": "alice",
  "message": "Meeting at 3 PM today",
  "timestamp": "2025-11-01T14:45:00Z"
}
```
**Your System**: Sends push notifications, logs message, updates UI.

## Project Structure 📁

```
springboot_webhook/
├── pom.xml                                    # Maven dependencies
├── README.md                                  # This documentation
├── test-webhook.ps1                          # PowerShell test script
└── src/
    ├── main/
    │   ├── java/com/example/webhook/
    │   │   ├── WebhookApplication.java        # Main Spring Boot app
    │   │   └── controller/
    │   │       └── WebhookController.java     # Webhook endpoint handler
    │   └── resources/
    │       └── application.properties         # App configuration (port 8081)
    └── test/
        └── java/com/example/webhook/
            └── WebhookControllerTest.java     # Unit tests
```

## Code Explanation 💻

### WebhookController.java
```java
@RestController
@RequestMapping("/webhook")  // Base URL: /webhook
public class WebhookController {

    @PostMapping  // Handles POST /webhook
    public ResponseEntity<String> receive(@RequestBody Map<String, Object> payload) {
        // Log the incoming webhook data
        System.out.println("Received webhook: " + payload);
        
        // Return 200 OK to acknowledge receipt
        return ResponseEntity.ok("Received");
    }
}
```

**What happens when external system calls this webhook:**
1. **Receives** JSON payload automatically
2. **Logs** the data to console
3. **Acknowledges** with HTTP 200 status
4. **External system** knows we received the notification

## Requirements 🛠️
- Java 17+
- Maven 3.6+
- Port 8081 available

## How to Run 🚀

### 1. Start the Application
```bash
mvn spring-boot:run
```

### 2. Test with PowerShell Script
```powershell
.\test-webhook.ps1
```

### 3. Manual Testing

**PowerShell:**
```powershell
# Simple test
Invoke-RestMethod -Uri "http://localhost:8081/webhook" -Method POST -ContentType "application/json" -Body '{"event":"test"}'

# Complex payload
$payload = @{
    event = "user_signup"
    user = @{
        id = 12345
        name = "John Doe"
        email = "john@example.com"
    }
    timestamp = Get-Date -Format "yyyy-MM-ddTHH:mm:ssZ"
} | ConvertTo-Json -Depth 3

Invoke-RestMethod -Uri "http://localhost:8081/webhook" -Method POST -ContentType "application/json" -Body $payload
```

**Curl:**
```bash
curl -X POST http://localhost:8081/webhook \
  -H "Content-Type: application/json" \
  -d '{"event":"order_created","order_id":12345}'
```

### 4. Run Tests
```bash
mvn test
```

### 5. Build JAR
```bash
mvn package
```

## What You'll See 👀

### Console Output:
```
Received webhook: {event=test}
Received webhook: {event=user_signup, user={id=12345, name=John Doe, email=john@example.com}, timestamp=2025-11-01T21:30:00Z}
```

### HTTP Response:
```
HTTP 200 OK
Content: "Received"
```

## Real-World Integration Examples 🔗

### 1. **Integrating with Stripe Payments**
```java
@PostMapping("/webhook/stripe")
public ResponseEntity<String> handleStripe(@RequestBody Map<String, Object> payload) {
    String eventType = (String) payload.get("type");
    
    switch(eventType) {
        case "payment_intent.succeeded":
            // Process successful payment
            processPayment(payload);
            break;
        case "payment_intent.payment_failed":
            // Handle failed payment
            handleFailedPayment(payload);
            break;
    }
    
    return ResponseEntity.ok("Processed");
}
```

### 2. **Integrating with GitHub**
```java
@PostMapping("/webhook/github")
public ResponseEntity<String> handleGitHub(@RequestBody Map<String, Object> payload) {
    String action = (String) payload.get("action");
    
    if ("opened".equals(action)) {
        // New pull request opened
        notifyTeam(payload);
    }
    
    return ResponseEntity.ok("Processed");
}
```

## Troubleshooting 🔧

| Problem | Solution |
|---------|----------|
| **Port 8081 in use** | Change `server.port` in `application.properties` |
| **Connection refused** | Make sure app is running with `mvn spring-boot:run` |
| **JSON parse error** | Ensure `Content-Type: application/json` header |
| **No webhook received** | Check firewall, use correct URL and port |

## Next Steps 🚀

1. **Add Authentication**: Verify webhook signatures
2. **Add Persistence**: Store webhook data in database
3. **Add Processing**: Handle different event types
4. **Add Monitoring**: Track webhook performance
5. **Add Retry Logic**: Handle failed webhook processing

## Summary 📝

This webhook application demonstrates the **push model** of communication where external systems notify you of events in real-time, just like your friend calling you when they reach home instead of you constantly calling to check!