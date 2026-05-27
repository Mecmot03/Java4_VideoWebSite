package Utils;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;

public class XJPA {
    private static volatile EntityManagerFactory factory;
    private static final Object LOCK = new Object();

    private XJPA() {
    }

    public static EntityManager getEntityManager() {
        return getFactory().createEntityManager();
    }

    private static EntityManagerFactory getFactory() {
        EntityManagerFactory currentFactory = factory;
        if (currentFactory != null && currentFactory.isOpen()) {
            return currentFactory;
        }

        synchronized (LOCK) {
            currentFactory = factory;
            if (currentFactory == null || !currentFactory.isOpen()) {
                try {
                    factory = Persistence.createEntityManagerFactory("default");
                } catch (RuntimeException ex) {
                    throw new IllegalStateException(
                            "Cannot initialize JPA. Check persistence.xml and SQL Server connection settings.",
                            ex
                    );
                }
            }
            return factory;
        }
    }
}
