package org.example.demoproject3.handlers;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

public interface NodeHandler {
    void renderGet(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException;
    default String handlePost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        return null;
    }
}
