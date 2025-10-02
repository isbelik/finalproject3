package org.example.demoproject3.handlers;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.demoproject3.util.Flash;
import org.example.demoproject3.model.NodeKey;

import java.io.IOException;

public class StartNode implements NodeHandler {
    @Override
    public void renderGet(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.getRequestDispatcher("/WEB-INF/jsp/firstQuestion.jsp").forward(req, resp);
    }

    @Override
    public String handlePost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String choice = req.getParameter("choice");
        String contextPath = req.getContextPath();
        if ("accept".equals(choice)) {
            return contextPath + "/game?node=" + NodeKey.BRIDGE.getKey();
        } else if ("decline".equals(choice)) {
            Flash.set(req.getSession(), "You have declined the challenge.", "Game over.");
            return contextPath + "/game?node=" + NodeKey.RESULT.getKey();
        }
        return null;
    }
}
