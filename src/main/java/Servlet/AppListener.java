package Servlet;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import jakarta.servlet.http.HttpSessionEvent;
import jakarta.servlet.http.HttpSessionListener;

@WebListener
public class AppListener implements ServletContextListener, HttpSessionListener {

    @Override
    public void sessionCreated(HttpSessionEvent se) {
        ServletContext ctx = se.getSession().getServletContext();
        synchronized (ctx) {
            int online = (Integer) ctx.getAttribute("online");
            online++;
            ctx.setAttribute("online", online);
        }
    }

    @Override
    public void sessionDestroyed(HttpSessionEvent se) {
        ServletContext ctx = se.getSession().getServletContext();
        synchronized (ctx) {
            int online = (Integer) ctx.getAttribute("online");
            online--;
            ctx.setAttribute("online", online);
        }
    }

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        //ServletContextListener.super.contextInitialized(sce);

        ServletContext ctx = sce.getServletContext();
        ctx.setAttribute("online", 0);
        System.out.println("AppListenerInitialized");

    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        //ServletContextListener.super.contextDestroyed(sce);
        System.out.println("AppListenerDestroyed");
    }
}
