package org.example.demoproject3;

import java.io.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

@WebServlet(name = "GameControllerServlet", value = "/game")
public class GameControllerServlet extends HttpServlet {


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String node = req.getParameter("node");

        if (node == null || node.isEmpty()) {
            req.getRequestDispatcher("WEB-INF/jsp/firstQuestion.jsp").forward(req, resp);
            return;
        }

        if (node.equals("start")) {
            req.getRequestDispatcher("WEB-INF/jsp/firstQuestion.jsp").forward(req, resp);
        }
    }
}