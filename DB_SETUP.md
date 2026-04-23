# Mini Shop Database Setup

Most likely cause in the original project: the app was not reading Derby at all. It used in-memory DAO lists instead of SQL.

## Files changed

- `glassfish-resources.xml`
- `src/main/java/com/example/minishop/util/DatabaseConfig.java`
- `src/main/java/com/example/minishop/util/DatabaseInitializer.java`
- `src/main/java/com/example/minishop/listener/DatabaseBootstrapListener.java`
- `src/main/java/com/example/minishop/dao/ProductDAOImpl.java`
- `src/main/java/com/example/minishop/dao/OrderDAOImpl.java`
- `src/main/java/com/example/minishop/dao/OrderItemDAOImpl.java`
- `src/main/java/com/example/minishop/controller/OrdersServlet.java`
- `src/main/webapp/orders.jsp`
- `src/main/webapp/WEB-INF/web.xml`

## Active database

The app now targets:

- Database: `minishopdb`
- JNDI: `jdbc/minishopdb`
- Schema: `MINISHOP`

Fallback local JDBC URL if JNDI is not available:

```text
jdbc:derby://localhost:1527/minishopdb;create=true
```

## Where to check

### `persistence.xml`

Current app flow is JDBC-based, not JPA-based. `persistence.xml` is not the active connection source for this project.

If you later convert to JPA, use:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<persistence version="3.0"
    xmlns="https://jakarta.ee/xml/ns/persistence"
    xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
    xsi:schemaLocation="https://jakarta.ee/xml/ns/persistence https://jakarta.ee/xml/ns/persistence/persistence_3_0.xsd">
    <persistence-unit name="minishopPU" transaction-type="JTA">
        <jta-data-source>jdbc/minishopdb</jta-data-source>
        <properties>
            <property name="jakarta.persistence.schema-generation.database.action" value="none"/>
        </properties>
    </persistence-unit>
</persistence>
```

### `web.xml`

Check:

```xml
<resource-ref>
    <res-ref-name>jdbc/minishopdb</res-ref-name>
    <res-type>javax.sql.DataSource</res-type>
    <res-auth>Container</res-auth>
</resource-ref>
```

### `glassfish-resources.xml`

This file defines the GlassFish JDBC pool and resource:

- `MinishopPool`
- `jdbc/minishopdb`

### `context.xml`

Not used for this GlassFish project. That file is usually Tomcat-specific.

### DAO classes

Check these files:

- `src/main/java/com/example/minishop/dao/ProductDAOImpl.java`
- `src/main/java/com/example/minishop/dao/OrderDAOImpl.java`
- `src/main/java/com/example/minishop/dao/OrderItemDAOImpl.java`

They now use SQL against `MINISHOP.PRODUCT`, `MINISHOP.CUSTOMER_ORDER`, and `MINISHOP.ORDER_ITEM`.

## How to verify the database actually used by the app

On startup, `DatabaseBootstrapListener` logs the active URL/user/schema in GlassFish logs.

It prints values from:

- `Connection.getMetaData().getURL()`
- `Connection.getMetaData().getUserName()`
- `Connection.getSchema()`

You can also open:

- `/products`
- `/orders`

and confirm data persists after redeploy.

## Create the database manually in NetBeans

1. `Services > Databases > Java DB > Start Server`
2. `Services > Databases > Java DB > Create Database`
3. Database Name: `minishopdb`
4. User: `minishop`
5. Password: `minishop123`

The app can also create the database automatically on first connection because the URL uses `;create=true`.

## Verify schema and tables

Run these SQL commands in NetBeans:

```sql
VALUES CURRENT SCHEMA;

SELECT s.SCHEMANAME, t.TABLENAME
FROM SYS.SYSTABLES t
JOIN SYS.SYSSCHEMAS s ON t.SCHEMAID = s.SCHEMAID
WHERE s.SCHEMANAME = 'MINISHOP'
ORDER BY t.TABLENAME;
```

Expected tables:

- `PRODUCT`
- `CUSTOMER_ORDER`
- `ORDER_ITEM`

## Insert test records manually

```sql
INSERT INTO MINISHOP.PRODUCT (ID, NAME, DESCRIPTION, CATEGORY, PRICE)
VALUES (101, 'Manual Test Product', 'Inserted directly in Derby', 'Manual', 12.50);

SELECT * FROM MINISHOP.PRODUCT WHERE ID = 101;
```

Then open `/products`. The product should appear in the catalog.

## Confirm order flow

1. Open `/products`
2. Add product to cart
3. Checkout
4. Open `/orders`

You should see the saved order loaded from Derby, not from memory.

## If the problem is in JPA annotations

This project is not using JPA entities right now. If you convert later, a valid entity looks like:

```java
@Entity
@Table(name = "PRODUCT", schema = "MINISHOP")
public class Product {
    @Id
    @Column(name = "ID")
    private Long id;

    @Column(name = "NAME")
    private String name;
}
```

## Example JDBC connection code

```java
try (Connection connection = DatabaseConfig.openConnection()) {
    System.out.println(connection.getMetaData().getURL());
    System.out.println(connection.getSchema());
}
```

## Debugging checklist

- Search the codebase for `sample`, `APP.`, `CATALOG`, `ORDERS`, `ORDER_ITEMS`
- Check GlassFish server log for the startup message from `DatabaseBootstrapListener`
- Verify `jdbc/minishopdb` exists under `GlassFish > Resources > JDBC`
- Run `Clean and Build`
- Undeploy the app
- Restart GlassFish
- Redeploy the app
- Refresh the NetBeans database connection
- Query `MINISHOP.PRODUCT` directly in NetBeans SQL

## Remove dependency on the default sample database completely

- Do not query `APP.PRODUCT`, `APP.PURCHASE_ORDER`, or `APP.CUSTOMER`
- Use only `minishopdb`
- Use only schema `MINISHOP`
- Use only app tables:
  - `MINISHOP.PRODUCT`
  - `MINISHOP.CUSTOMER_ORDER`
  - `MINISHOP.ORDER_ITEM`
- Keep DAO logic on the new SQL tables only
