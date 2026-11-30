# Contract changelog

Every change to `contract/openapi.yaml`, newest first, appended by `/contract`. Format:

`## <YYYY-MM-DD HH:MM> — <owner> — <summary>` then `- Breaking: yes|no` (if yes: `- Ack: <other lane, time>`) and `- Endpoints: <list>`.

## 2026-11-30 — kit — lint fix
- Breaking: no
- Endpoints: none changed. `servers` is now relative (`/`), `GET /health` has `security: []`. `redocly lint` passes.

## 0.1.0 — kit stub
- Breaking: no
- Endpoints: added `GET /health` → `{"status": "ok"}`
