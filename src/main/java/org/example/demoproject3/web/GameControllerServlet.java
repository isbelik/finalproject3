package org.example.demoproject3.web;

import java.io.*;
import java.util.Collections;
import java.util.EnumMap;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.example.demoproject3.handlers.*;
import org.example.demoproject3.model.NodeKey;

@WebServlet(name = "GameControllerServlet", value = "/game")
public class GameControllerServlet extends HttpServlet {


    private Map<NodeKey, NodeHandler> routes;

    @Override
    public void init()  {
        Map<NodeKey, NodeHandler> map = new EnumMap<>(NodeKey.class);
        map.put(NodeKey.START, new StartNode());
        map.put(NodeKey.BRIDGE, new BridgeNode());
        map.put(NodeKey.AUTH, new AuthNode());
        map.put(NodeKey.RESULT, new ResultNode());
        this.routes = Collections.unmodifiableMap(map);
    }

    private NodeHandler handler(NodeKey key) {
        return routes.get(key);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        NodeKey key = NodeKey.from(req.getParameter("node"));
        handler(key).renderGet(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        NodeKey key = NodeKey.from(req.getParameter("node"));
        String ctx  = req.getContextPath();

        String redirect = handler(key).handlePost(req, resp);

        if(!resp.isCommitted()) {
            resp.sendRedirect(redirect != null ? redirect : (ctx + "/game?node=" + NodeKey.START.getKey()));
        }
    }
}