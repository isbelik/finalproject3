package org.example.demoproject3.handlers;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.demoproject3.util.Flash;
import org.example.demoproject3.model.NodeKey;

import java.io.IOException;

public class BridgeNode implements NodeHandler {
    @Override
    public void renderGet(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.getRequestDispatcher("/WEB-INF/jsp/secondQuestion.jsp").forward(req, resp);
    }

    @Override
    public String handlePost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String choice = req.getParameter("choice");
        String contextPath = req.getContextPath();

        if (choice.equals("bridge-up")) {
            return contextPath + "/game?node=" + NodeKey.AUTH.getKey();
        } else if (choice.equals("bridge-decline")) {
            Flash.set(req.getSession(), "You refused to negotiate.", "The game is over.");
            return contextPath + "/game?node=" + NodeKey.RESULT.getKey();
        }
        return null;
    }
}
