-- ==========================================================
-- 02. DATUBĀZES UN SQL — ATKĀRTOJUMS (11-019 – 11-023)
-- ==========================================================
-- Vaicājumi vienai tabulai: SELECT, WHERE, ORDER BY, LIMIT,
-- DISTINCT, AND/OR/IN/BETWEEN/LIKE/NULL, agregātfunkcijas,
-- GROUP BY un HAVING.
-- Datubāze: skola.db. Teorija un piemēri: teorija.sql
--
-- Pie katra uzdevuma norādīts rezultāts pārbaudei. Ja tavs
-- rezultāts atšķiras, vispirms pārlasi nosacījumu.
-- ==========================================================


-- ----------------------------------------------------------
-- 11-019 · SELECT un WHERE
-- ----------------------------------------------------------

-- A1. Izvadi visus pulciņus.
--     Pārbaudei: 8 rindas.

-- github.com/atisozols/11-klase
-- 02-datubazes
-- atkartojums.sql

-- SELECT * FROM pulcini;

-- A2. Izvadi tikai skolotāju vārdus, uzvārdus un e-pastus.
--     Pārbaudei: 12 rindas, 3 kolonnas.

-- SELECT vards, uzvards, epasts FROM skolotaji;

-- A3. Izvadi pulciņus, kuros ir vairāk nekā 15 vietu.
--     Pārbaudei: 4 rindas.

-- SELECT nosaukums FROM pulcini WHERE vietu_skaits > 15;

-- A4. Izvadi skolēnus, kas mācās klasē ar id 4.
--     Pārbaudei: 13 rindas.




-- A5. Izvadi visas atzīmes programmēšanā (prieksmets_id = 1).
--     Pārbaudei: 103 rindas.




-- A6. ★ Izvadi skolēnus, kas NAV dzimuši 2009. gadā.
--     Pārbaudei: 44 rindas.

-- SELECT * FROM skoleni WHERE dzimsanas_gads != 2009;



-- ----------------------------------------------------------
-- 11-020 · Kārtošana un ierobežošana
-- ----------------------------------------------------------

-- A7. Izvadi pulciņu nosaukumus un vietu skaitu, sakārtotus pēc vietu skaita dilstoši.
--     Pārbaudei: pirmais ir Koris, pēdējā — Astronomija.

-- SELECT * FROM pulcini ORDER BY vietu_skaits DESC;


-- A8. Izvadi trīs pulciņus, kuros ir vismazāk vietu.
--     Pārbaudei: Astronomija, Fotogrāfija, Robotika.

-- SELECT * FROM pulcini ORDER BY vietu_skaits ASC LIMIT 3;


-- A9. Izvadi visas dažādās nedēļas dienas, kurās notiek pulciņi, katru vienu reizi.
--     Pārbaudei: 5 rindas.

-- SELECT DISTINCT diena FROM pulcini;


-- A10. Izvadi skolotājus, sakārtotus pēc vārda, tad pēc uzvārda.
--      Pārbaudei: abi Matīsi — vispirms Eglītis, tad Riekstiņš.




-- A11. ★ Izvadi trīs pēdējās matemātikā (prieksmets_id = 2) izliktās atzīmes kopā ar datumu.
--      Pārbaudei: jaunākais datums ir 2025-12-27.





-- ----------------------------------------------------------
-- 11-021 · Salikti nosacījumi
-- ----------------------------------------------------------

-- A12. Izvadi matemātikas atzīmes no 4 līdz 6 (ieskaitot), izmantojot BETWEEN.
--      Pārbaudei: 44 rindas.




-- A13. Izvadi pulciņus, kas NENOTIEK ne otrdienā, ne trešdienā. Izmanto IN.
--      Pārbaudei: 4 rindas.

-- SELECT * FROM pulcini WHERE diena NOT IN ('otrdiena', 'trešdiena');

-- A14. Izvadi skolotājus, kuru uzvārds beidzas ar «š».
--      Pārbaudei: 3 rindas.

-- SELECT * FROM skolotaji WHERE uzvards LIKE '%š';


-- A15. Izvadi visas decembrī izliktās atzīmes, izmantojot LIKE.
--      Pārbaudei: 248 rindas.




-- A16. Izvadi skolēnus, kas dzimuši 2010. gadā UN kuriem ir norādīts e-pasts.
--      Pārbaudei: 23 rindas.




-- A17. ★ Izvadi skolēnus, kuru vārdā ir tieši četri burti.
--      Pārbaudei: 10 rindas.





-- ----------------------------------------------------------
-- 11-022 · Agregātfunkcijas
-- ----------------------------------------------------------

-- A18. Cik pavisam ir pulciņu un cik tajos kopā ir vietu? Vienā vaicājumā.
--      Pārbaudei: 8 un 139.




-- A19. Kāda ir vidējā atzīme matemātikā, noapaļota līdz vienam ciparam aiz komata?
--      Pārbaudei: 6.8

-- SELECT * FROM atzimes WHERE prieksmets_id = 2;

-- SELECT AVG(atzime) FROM atzimes WHERE prieksmets_id = 2;


-- A20. Kurš ir agrākais un vēlākais skolēnu dzimšanas gads?
--      Pārbaudei: 2008 un 2010.




-- A21. Kurā datumā tika izlikta pirmā un kurā — pēdējā atzīme?
--      Pārbaudei: 2025-09-01 un 2025-12-28.




-- A22. Cik atzīmju ir skolēnam ar id 7?
--      Pārbaudei: 29.




-- A23. ★ Cik atzīmju ir 9 vai 10? Kādu daļu (procentos) tās veido no visām atzīmēm?
--      Pārbaudei: 142 atzīmes, ap 14.8 %.





-- ----------------------------------------------------------
-- 11-023 · GROUP BY
-- ----------------------------------------------------------

-- A24. Cik pulciņu notiek katrā nedēļas dienā?
--      Pārbaudei: 5 rindas, otrdienā — 2.




-- A25. Cik atzīmju ir izliktas katrā priekšmetā?
--      Pārbaudei: 10 rindas, priekšmetā ar id 8 — 107.




-- A26. Izvadi piecus skolēnus (skolens_id) ar augstāko vidējo atzīmi.
--      Pārbaudei: pirmais ir skolens_id 63 ar 7.53.




-- A27. Izvadi tās nedēļas dienas, kurās notiek vairāk nekā viens pulciņš.
--      Pārbaudei: 3 rindas.




-- A28. Cik skolēniem katrā klasē nav norādīts e-pasts?
--      Pārbaudei: 5 rindas, klasē ar id 3 — 2.




-- A29. Izvadi skolotājus (skolotajs_id), kas vada vairāk nekā vienu pulciņu, un kopējo vietu
--      skaitu viņu pulciņos.
--      Pārbaudei: 2 rindas.




-- A30. ★ Cik skolēnu ir saņēmuši vismaz trīs atzīmes, kas ir 4 vai zemākas? Izvadi viņu id
--      un šādu atzīmju skaitu.
--      Pārbaudei: 12 rindas.
