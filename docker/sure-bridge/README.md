# Sure Bridge

Private reconciliation API for Sure. This stack does not include the snapshot collector, wallet descriptors, or scheduled writes.

Before creating the Portainer stack, publish `ghcr.io/lukeroberts/sure-bridge:b3b6ab4fe138e84cc01d42d8f2f423f1ad1b66eb` from private repository commit `b3b6ab4`. Use a TLS reverse proxy with the local access list to forward requests to `sure-bridge-api:8000`. Preserve the Authorization header: the API verifies Authentik bearer tokens directly. A browser session alone does not authorize report access. PostgreSQL initializes on first boot from the inline schema, with the `db` alias restricted to the internal network. Create a dedicated OAuth provider/application and require the `bridge.read` scope. Pin its RS256 public key in `OIDC_PUBLIC_KEY`, using literal `\n` separators.

Required Portainer secrets: `BRIDGE_ADMIN_PASSWORD`, `BRIDGE_DB_PASSWORD`, `OIDC_ISSUER`, `OIDC_SUBJECT`, `OIDC_AUDIENCE`, `OIDC_PUBLIC_KEY`. Do not set `BRIDGE_TOKEN`. Merging this file to the tracked branch can deploy the stack once Portainer is configured; do not merge before the image and Authentik provider exist.
