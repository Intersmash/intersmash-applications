# Intersmash Applications - WildFly Timer Expiration Store

A WildFly/JBoss EAP 8.x application which is provisioned by the `wildfly-maven-plugin`, providing a service 
to store timer expirations to a remote persistence layer, abstracted by the 
[persistence.xml](./src/main/resources/META-INF/persistence.xml) definition.

The persistence.xml definition configures a `primary` persistence unit, held by a `java:jboss/datasources/PostgreSQLDS` 
datasource, which must be backed by a PostgreSQL service. 

The application provides a remote EJB service to record timer expirations, and exposes an endpoint to get or delete
persisted timer expirations.

The WildFly/JBoss EAP Maven plugin is configured to build the application and the trimmed server, based on required
feature packs, and to include the [extensions/preconfigure.sh](./extra-content/extensions/preconfigure.sh) S2I hook,
which secures client access to the timer expiration storage service.

## Client credentials

No credentials are stored in the repository. When the container starts, the `preconfigure.sh` hook runs the server's
`add-user.sh` utility to add an application user (`ApplicationRealm`) to `application-users.properties`,
using the following environment variables:

| Setting          | Environment variable                    |
|------------------|-----------------------------------------|
| User name        | `TIMER_EXPIRATION_SECURITY_PRINCIPAL`   |
| User password    | `TIMER_EXPIRATION_SECURITY_CREDENTIALS` |

If any of them is not set, no user is created and remote clients won't be able to authenticate.

Clients such as the `wildfly-distributed-timers-infinispan` application must be configured with the same values, via the
`timer.expiration.security.principal` and `timer.expiration.security.credentials` system properties or via the
`TIMER_EXPIRATION_SECURITY_PRINCIPAL` and `TIMER_EXPIRATION_SECURITY_CREDENTIALS` environment variables.
