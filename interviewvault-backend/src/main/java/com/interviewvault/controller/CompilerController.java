package com.interviewvault.controller;

import com.interviewvault.dto.request.RunCodeRequest;
import com.interviewvault.dto.response.RunCodeResponse;
import com.interviewvault.service.CompilerService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/compiler")
@RequiredArgsConstructor
public class CompilerController {

    private final CompilerService compilerService;

    @PostMapping("/run")
    public ResponseEntity<RunCodeResponse> runCode(@Valid @RequestBody RunCodeRequest request) {

        RunCodeResponse response =
                compilerService.runCode(request);

        return ResponseEntity.ok(response);
    }
}