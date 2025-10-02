package org.example.demoproject3.handlers;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.demoproject3.util.Flash;

import java.io.IOException;

public class ResultNode implements NodeHandler {
    @Override
    public void renderGet(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        Flash.moveToRequest(req);
        req.getRequestDispatcher("WEB-INF/jsp/result.jsp").forward(req, resp);
    }
}
