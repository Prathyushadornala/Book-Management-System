
package com.bookmanagement.listener;

import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.ConcurrentMap;

import javax.servlet.annotation.WebListener;
import javax.servlet.http.HttpSession;
import javax.servlet.http.HttpSessionAttributeListener;
import javax.servlet.http.HttpSessionBindingEvent;
import javax.servlet.http.HttpSessionEvent;
import javax.servlet.http.HttpSessionListener;

@WebListener
public class SessionTrackerListener
        implements HttpSessionListener, HttpSessionAttributeListener {

    // Stores active user sessions: session ID -> user ID
    private static final ConcurrentMap<String, Integer> onlineUsers =
            new ConcurrentHashMap<>();

    @Override
    public void attributeAdded(HttpSessionBindingEvent event) {

        if ("userRole".equals(event.getName())) {

            HttpSession session = event.getSession();

            String role = String.valueOf(event.getValue());

            if ("USER".equalsIgnoreCase(role)) {

                Object userId = session.getAttribute("userId");

                if (userId instanceof Number) {
                    onlineUsers.put(
                            session.getId(),
                            ((Number) userId).intValue()
                    );
                }
            }
        }
    }

    @Override
    public void attributeRemoved(HttpSessionBindingEvent event) {

        if ("userRole".equals(event.getName())) {
            onlineUsers.remove(event.getSession().getId());
        }
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent event) {

        onlineUsers.remove(event.getSession().getId());
    }

    @Override
    public void sessionCreated(HttpSessionEvent event) {
        // No action needed when a session is created.
    }

    @Override
    public void attributeReplaced(HttpSessionBindingEvent event) {
        // No action needed for this application.
    }

    // Count unique users, not duplicate sessions
    public static int getOnlineUserCount() {

        return (int) onlineUsers.values()
                .stream()
                .distinct()
                .count();
    }
}
