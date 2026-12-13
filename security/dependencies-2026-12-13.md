# Dependency- und Sicherheitsprüfung vom 13. Dezember 2026

Direkte Abhängigkeiten wurden auf aktuelle stabile Patch- und Minor-Versionen
aktualisiert. Der Lockfile-Baum wurde innerhalb der Vorgaben der jeweiligen
Paketversionen neu aufgelöst. Die Coolify-Laufzeit bleibt auf Node.js 26.15.0 LTS.

| Prüfung | Vor der Aktualisierung | Nach der Aktualisierung |
| --- | --- | --- |
| `npm audit` | 12 Meldungen, davon 1 kritisch, 2 hoch und 9 mittel | 0 Meldungen |
| `npm audit --omit=dev` | 2 hohe Meldungen | 0 Meldungen |

Die beiden Produktionsmeldungen betrafen DOMPurify bis 3.4.18 und React Router
8.0.0 bis 8.5.0. Der neue Lockfile verwendet DOMPurify 3.5.1 und React Router
8.5.4. In der Entwicklungswerkzeugkette löst er `cross-spawn` 7.1.2 und
`minimatch` 11.0.13 auf. ESLint ist auf 10.17.0 und `typescript-eslint` auf
8.75.0 aktualisiert.

Die Node-Typen folgen mit `@types/node` 26.6.12 der im Container verwendeten
Hauptversion. TypeScript bleibt bei 6.0.3. Der veröffentlichte Supportbereich von
`typescript-eslint` 8.75.0 endet vor TypeScript 6.1.
[Versionsanforderungen von typescript-eslint](https://typescript-eslint.io/users/dependency-versions/)

Die Prüfungen liefen mit Node.js 26.15.0 gegen den aktualisierten Lockfile.
`npm ci`, `npm ls --all`, ESLint und der TypeScript-/Vite-Produktionsbuild
waren erfolgreich. Die Audit-Zahlen beziehen sich auf die am Prüfungstag
verfügbaren npm-Advisories.

[Vorheriger Prüfstand vom 25. Oktober 2026](dependencies-2026-10-25.md)
