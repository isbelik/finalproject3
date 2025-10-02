package org.example.demoproject3.handlers;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.example.demoproject3.util.Flash;
import org.example.demoproject3.model.NodeKey;

import java.io.IOException;

public class AuthNode implements NodeHandler {
    @Override
    public void renderGet(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        req.getRequestDispatcher("/WEB-INF/jsp/thirdQuestion.jsp").forward(req, resp);
    }

    @Override
    public String handlePost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String choice = req.getParameter("choice");
        String contextPath = req.getContextPath();

        if (choice.equals("truth")) {
            Flash.set(req.getSession(), "Victory", "You were sent back home.");
            return contextPath + "/game?node=" + NodeKey.RESULT.getKey();
        } else if (choice.equals("lie")) {
            Flash.set(req.getSession(), "Your lie has been exposed.", "The game is over.");
            return contextPath + "/game?node=" + NodeKey.RESULT.getKey();
        }
        return null;
    }
}
