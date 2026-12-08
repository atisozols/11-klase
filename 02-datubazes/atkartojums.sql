-- ==========================================================
-- 02. DATUBĀZES UN SQL — ATKĀRTOJUMS (11-019 – 11-023)
-- ==========================================================
-- Vaicājumi vienai tabulai: SELECT, WHERE, ORDER BY, LIMIT,
-- DISTINCT, AND/OR/IN/BETWEEN/LIKE/NULL, agregātfunkcijas,
-- GROUP BY un HAVING.
-- Otrā puse (A31–A52): saistītas tabulas (JOIN, LEFT JOIN),
-- JOIN kopā ar GROUP BY, CREATE TABLE, INSERT, UPDATE.
-- Datubāze: skola.db. Teorija un piemēri: teorija.sql
--
-- Pie katra uzdevuma norādīts rezultāts pārbaudei. Ja tavs
-- rezultāts atšķiras, vispirms pārlasi nosacījumu.
--
-- Pārbaudes darbs 15.12. — abas puses.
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




-- ==========================================================
-- TURPINĀJUMS — SAISTĪTAS TABULAS UN TABULU IZVEIDE
-- ==========================================================
-- JOIN, LEFT JOIN, JOIN kopā ar GROUP BY, CREATE TABLE,
-- INSERT, UPDATE, DELETE.
-- Šī ir pārbaudes darba (15.12.) otrā puse.
--
-- UZMANĪBU: no A46 uzdevumi maina datubāzi. Vispirms izveido
-- kopiju un strādā ar to:  cp skola.db mana.db
-- ==========================================================


-- ----------------------------------------------------------
-- JOIN · divas tabulas
-- ----------------------------------------------------------

-- A31. Katram skolēnam izvadi vārdu, uzvārdu un klases nosaukumu.
--      Sakārto pēc klases, tad pēc uzvārda.
--      Pārbaudei: 67 rindas, pirmais Gustavs Auziņš no 10.a.

-- SELECT s.vards, s.uzvards, k.nosaukums FROM skoleni s
-- JOIN klases k ON s.klase_id=k.id;


-- A32. Katram priekšmetam izvadi nosaukumu un skolotāja vārdu, uzvārdu.
--      Pārbaudei: 10 rindas. Angļu valodu māca Līva Balodie.

-- SELECT p.nosaukums, s.vards, s.uzvards FROM prieksmeti p
-- JOIN skolotaji s ON p.skolotajs_id = s.id;


-- A33. Katram pulciņam izvadi nosaukumu, dienu un skolotāja uzvārdu.
--      Pārbaudei: 8 rindas. Basketbolu vada Riekstiņš, trešdienā.

-- SELECT p.nosaukums, p.diena, s.uzvards FROM pulcini p
-- JOIN skolotaji s ON p.skolotajs_id = s.id;


-- A34. Katrai klasei izvadi nosaukumu un audzinātāja vārdu, uzvārdu.
--      Pārbaudei: 6 rindas. 10.b audzinātājs ir Emīls Auziņš.

-- SELECT k.nosaukums, s.vards, s.uzvards FROM klases k
-- JOIN skolotaji s ON k.audzinatajs_id = s.id;


-- A35. Izvadi 11.b klases skolēnu vārdus un uzvārdus. Klasi atrodi pēc
--      nosaukuma, nevis pēc id.
--      Pārbaudei: 13 rindas.

-- SELECT s.vards, s.uzvards, k.nosaukums FROM skoleni s
-- JOIN klases k ON s.klase_id = k.id
-- WHERE k.nosaukums = '11.b';

-- ----------------------------------------------------------
-- JOIN · trīs tabulas
-- ----------------------------------------------------------

-- A36. Izvadi, kurš skolēns (uzvārds) ir pieteicies kuram pulciņam.
--      Sakārto pēc pulciņa nosaukuma, tad pēc uzvārda.
--      Pārbaudei: 46 rindas.

-- SELECT s.uzvards, p.nosaukums FROM skoleni s
-- JOIN dalibnieki d ON s.id = d.skolens_id
-- JOIN pulcini p ON d.pulcins_id = p.id
-- ORDER BY p.nosaukums, s.uzvards;

-- A37. Izvadi visus desmitniekus: skolēna vārds, uzvārds un priekšmets.
--      Pārbaudei: 49 rindas.

-- SELECT s.vards, s.uzvards, p.nosaukums 
-- FROM skoleni s
-- JOIN atzimes a ON s.id = a.skolens_id
-- JOIN prieksmeti p ON a.prieksmets_id = p.id
-- WHERE a.atzime = 10;


-- ----------------------------------------------------------
-- LEFT JOIN · kad vajag arī to, kam nav pāra
-- ----------------------------------------------------------

-- A38. Kuriem pulciņiem nav neviena dalībnieka?
--      Pārbaudei: 2 rindas — Astronomija un Teātris.
--      Padoms: LEFT JOIN un WHERE ... IS NULL.

-- SELECT p.nosaukums FROM pulcini p 
-- LEFT JOIN dalibnieki d ON p.id = d.pulcins_id 
-- WHERE d.skolens_id IS NULL;

-- A39. Kuri skolēni nav nevienā pulciņā? Izvadi vārdu un uzvārdu.
--      Pārbaudei: 31 rinda.

-- SELECT * FROM skoleni s
-- LEFT JOIN dalibnieki d ON s.id = d.skolens_id
-- WHERE d.skolens_id IS NULL;

-- A40. Kuri skolotāji nemāca nevienu priekšmetu?
--      Pārbaudei: 4 rindas.

-- SELECT * FROM skolotaji s
-- LEFT JOIN prieksmeti p ON s.id = p.skolotajs_id
-- WHERE p.skolotajs_id IS NULL;


-- ----------------------------------------------------------
-- JOIN + GROUP BY
-- ----------------------------------------------------------

-- A41. Cik skolēnu ir katrā klasē? Izvadi klases nosaukumu un skaitu.
--      Pārbaudei: 6 rindas. 10.a — 11, 10.b — 13, 11.a — 10.

-- SELECT k.nosaukums, COUNT(*) AS skolenu_skaits FROM skoleni s
-- JOIN klases k ON s.klase_id = k.id
-- GROUP BY k.nosaukums;


-- A42. Kāda ir vidējā atzīme katrā klasē? Noapaļo līdz 2 cipariem,
--      sakārto no augstākās.
--      Pārbaudei: 6 rindas. Augstākā 12.b — 6.76, zemākā 12.a — 6.57.

SELECT k.nosaukums, ROUND(AVG(atzime), 2) AS vid_atzime FROM klases k
JOIN skoleni s ON s.klase_id = k.id
JOIN atzimes a ON a.skolens_id = s.id
GROUP BY k.id
ORDER BY vid_atzime DESC;

-- A43. Katram priekšmetam izvadi nosaukumu, skolotāja uzvārdu, vidējo
--      atzīmi (2 cipari) un atzīmju skaitu. Sakārto pēc vidējās dilstoši.
--      Pārbaudei: 10 rindas. Programmēšana — Riekstiņš, 6.88, 103 atzīmes.




-- A44. Pulciņu noslodze: nosaukums, vietu skaits, cik vietas aizņemtas un
--      cik brīvas. Sakārto pēc brīvo vietu skaita.
--      Pārbaudei: 8 rindas. Korim 11 dalībnieki un 29 brīvas vietas;
--      Teātrim 0 un 18.




-- A45. Kuri skolotāji vada vairāk nekā vienu pulciņu? Izvadi uzvārdu,
--      pulciņu skaitu un kopējo vietu skaitu viņu pulciņos.
--      Pārbaudei: 2 rindas — Riekstiņš (2, 27) un Sproģis (2, 18).




-- ----------------------------------------------------------
-- CREATE TABLE
-- ----------------------------------------------------------
-- No šeit uzdevumi maina datubāzi. Strādā ar kopiju!

-- A46. Izveido tabulu kabineti:
--        id           — primārā atslēga
--        numurs       — teksts, obligāts, nedrīkst atkārtoties
--        stavs        — vesels skaitlis, obligāts
--        vietu_skaits — vesels skaitlis, obligāts
--      Pārbaudei: PRAGMA table_info(kabineti); dod 4 rindas.




-- A47. Izveido tabulu nodarbibas, kas saista priekšmetu ar kabinetu:
--        id, prieksmets_id, kabinets_id, diena, laiks
--      prieksmets_id un kabinets_id ir ārējās atslēgas uz attiecīgajām
--      tabulām. diena drīkst būt tikai darbdiena — pievieno CHECK.
--      Pārbaudei: mēģini ievietot dienu 'sestdiena' — datubāzei tas
--      jānoraida.




-- A48. Pievieno tabulai pulcini kolonnu kabinets_id.
--      Padoms: ALTER TABLE ... ADD COLUMN.




-- ----------------------------------------------------------
-- INSERT, UPDATE, DELETE
-- ----------------------------------------------------------

-- A49. Ievieto tabulā kabineti trīs kabinetus ar vienu INSERT:
--        201 (2. stāvs, 30 vietas), 202 (2. stāvs, 24), 310 (3. stāvs, 18).
--      Pārbaudei: SELECT COUNT(*) FROM kabineti; dod 3.




-- A50. Ievieto nodarbību: Programmēšana, kabinets 310, otrdiena, 09:40.
--      Nedrīksti rakstīt id skaitļus — atrodi tos vaicājumā pēc nosaukuma
--      un numura.
--      Pārbaudei: nodarbības prieksmets_id atbilst Programmēšanai.




-- A51. Visiem skolēniem, kuriem nav e-pasta, izveido to pēc shēmas
--      vards.uzvards@trvg.lv (ar mazajiem burtiem).
--      Pārbaudei: izmainītas 6 rindas; pēc tam neviens skolēns nav bez
--      e-pasta.
--      Padoms: || savieno tekstu, LOWER() pārveido mazajos burtos.
--      Pajautā sev: kas notiek ar garumzīmēm? Vai tāds e-pasts strādātu?




-- A52. ★ Izveido tabulu pulcinu_kopsavilkums (nosaukums, dalibnieki,
--      brivas_vietas) un aizpildi to ar VIENU INSERT, kas ņem datus no
--      pulcini un dalibnieki — nevis ar roku ierakstītiem skaitļiem.
--      Pārbaudei: 8 rindas; Koris 11 un 29; Teātris 0 un 18.
