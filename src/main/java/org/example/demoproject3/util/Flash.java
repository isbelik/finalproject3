package org.example.demoproject3.util;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

public final class Flash {
    private Flash() {
    }

    private static final String KEY_TITLE = "resultTitle";
    private static final String KEY_TEXT = "resultText";

    public static void set(HttpSession session, String title, String text) {
        session.setAttribute(KEY_TITLE, title);
        session.setAttribute(KEY_TEXT, text);
    }

    public static void moveToRequest(HttpServletRequest req) {
        HttpSession session = req.getSession(false);
        if (session == null) return;

        Object title = session.getAttribute(KEY_TITLE);
        Object text = session.getAttribute(KEY_TEXT);

        if (title != null) {
            req.setAttribute(KEY_TITLE, title);
        }

        if (text != null) {
            req.setAttribute(KEY_TEXT, text);
        }

        session.removeAttribute(KEY_TITLE);
        session.removeAttribute(KEY_TEXT);
    }
}
