package org.example.demoproject3.model;

public enum NodeKey {
    START("start"),
    BRIDGE("bridge"),
    AUTH("auth"),
    RESULT("result");

    private final String key;
    NodeKey(String key) {
        this.key = key;
    }

    public String getKey() {
        return key;
    }

    public static NodeKey from(String raw) {
        if (raw == null) return START;
        for (NodeKey k : values()) {
            if (k.key.equals(raw)) return k;
        }
        return START;
    }
}
