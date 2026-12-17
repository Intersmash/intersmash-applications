#!/bin/bash
#
# Intentionally empty.
#
# wildfly-cekit-modules (configure_extensions.sh) only runs postconfigure.sh *before* the generated CLI script is
# executed when a delayedpostconfigure.sh file exists too. Otherwise postconfigure.sh would run after the CLI script
# execution, which is too late to adjust the keycloak-saml IdP entity ID. See postconfigure.sh.
exit 0
