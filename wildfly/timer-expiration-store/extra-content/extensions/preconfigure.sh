#!/bin/bash
#
# S2I extension hook, executed by wildfly-cekit-modules (configure_extensions.sh) when the container starts, *before*
# the server is configured and started.
#
# What: creates the application user which clients (e.g. the wildfly-distributed-timers-infinispan application) use to
# authenticate when invoking the timer expiration store remote EJB. The user is added to the ApplicationRealm
# application-users.properties file with the server's add-user.sh utility, which stores the proper hash of the password
# (HEX(MD5(username:realm:password))), so that neither the credentials nor their hash have to be committed to the repo.
#
# The credentials are read from the same environment variables the client applications use:
#
#   TIMER_EXPIRATION_SECURITY_PRINCIPAL    the user name
#   TIMER_EXPIRATION_SECURITY_CREDENTIALS  the user password

if [ -z "${TIMER_EXPIRATION_SECURITY_PRINCIPAL}" ] || [ -z "${TIMER_EXPIRATION_SECURITY_CREDENTIALS}" ]; then
  echo "ERROR timer-expiration-store: TIMER_EXPIRATION_SECURITY_PRINCIPAL and TIMER_EXPIRATION_SECURITY_CREDENTIALS must be set. with no application user, remote clients won't be able to authenticate."
  exit 1
fi

# -a: application user (ApplicationRealm), -s: silent, -sc: server configuration directory
if "${JBOSS_HOME}/bin/add-user.sh" -a -s \
  -sc "${JBOSS_HOME}/standalone/configuration" \
  -u "${TIMER_EXPIRATION_SECURITY_PRINCIPAL}" \
  -p "${TIMER_EXPIRATION_SECURITY_CREDENTIALS}" > /dev/null; then
  echo "INFO timer-expiration-store: application user '${TIMER_EXPIRATION_SECURITY_PRINCIPAL}' created."
else
  echo "ERROR timer-expiration-store: failed to create the application user '${TIMER_EXPIRATION_SECURITY_PRINCIPAL}'."
  exit 1
fi
