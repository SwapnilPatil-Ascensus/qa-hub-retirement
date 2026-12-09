# Teams confirmation (saved from Swapnil chat 2026-12-07)

Participants: Himanshu Mishra, Erik Youdal, Ian Macphail

- Current (wrong for equal): `IF(H<=E, "Date of hire cannot be before business establishment date.", "")`
- Erik: Should be `H<E` — equal is allowed
- Ian: Erik is correct
- Himanshu confirmed

Rule under test: error only when participantDOH **&lt;** businessEstablishmentDate. Equal and after are allowed.

Evidence image: `evidence/teams/03-teams-erik-ian-confirm-H-lt-E.png`
