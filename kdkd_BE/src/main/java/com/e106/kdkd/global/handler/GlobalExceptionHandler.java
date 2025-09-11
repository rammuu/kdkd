package com.e106.kdkd.global.handler;

import com.e106.kdkd.s3.exception.FileUploadFailureException;
import com.e106.kdkd.s3.exception.IllegalFileTypeException;
import com.e106.kdkd.s3.exception.StorageWriteException;
import com.e106.kdkd.s3.exception.TooBigFileSizeException;
import io.swagger.v3.oas.annotations.Hidden;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.RestControllerAdvice;

@Hidden
@RestControllerAdvice
public class GlobalExceptionHandler {
    @ExceptionHandler(IllegalArgumentException.class)
    public ResponseEntity<?> illegalArgumentExceptionHandler(IllegalArgumentException e) {
        return ResponseEntity.badRequest().body(e.getMessage());
    }

    @ExceptionHandler(FileUploadFailureException.class)
    public ResponseEntity<?> fileUploadFailureExceptionHandler(FileUploadFailureException e) {
        return ResponseEntity.badRequest().body(e.getMessage());
    }

    @ExceptionHandler(IllegalFileTypeException.class)
    public ResponseEntity<?> illegalFileTypeExceptionHandler(IllegalFileTypeException e) {
        return ResponseEntity.badRequest().body(e.getMessage());
    }

    @ExceptionHandler(StorageWriteException .class)
    public ResponseEntity<?> storageWriteExceptionHandler(StorageWriteException e) {
        return ResponseEntity.badRequest().body(e.getMessage());
    }

    @ExceptionHandler(TooBigFileSizeException.class)
    public ResponseEntity<?> tooBigFileSizeExceptionHandler(TooBigFileSizeException e) {
        return ResponseEntity.badRequest().body(e.getMessage());
    }

}
