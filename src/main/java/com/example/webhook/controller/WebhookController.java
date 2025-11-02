package com.example.webhook.controller;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping("/webhook")
public class WebhookController {

    @PostMapping
    public ResponseEntity<String> receive(@RequestBody Map<String, Object> payload) {
        // Simple handling: log to stdout and return 200 OK
        System.out.println("Received webhook: " + payload);
        return ResponseEntity.ok("Received");
    }
}