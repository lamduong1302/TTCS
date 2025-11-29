package listener;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import util.BookingScheduler;

@WebListener
public class AppContextListener implements ServletContextListener {
    
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("Khởi động BookingScheduler...");
        BookingScheduler.start();
    }
    
    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("Dừng BookingScheduler...");
        BookingScheduler.stop();
    }
}

