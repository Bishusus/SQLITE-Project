INSERT INTO  "people"("id","first_name","last_name","email")
VALUES (1,'Bishesh','Pradhananga','bis123@gmail.com') ;

INSERT INTO  "people"("id","first_name","last_name","email")
VALUES (2,'David','Malan','david123@gmail.com') ;

INSERT INTO  "people"("id","first_name","last_name","email")
VALUES (3,'Cater','Zenke','carter123@gmail.com') ;

INSERT INTO  "people"("id","first_name","last_name","email")
VALUES (4,'Brian','Yu','brian123@gmail.com') ;

INSERT INTO  "people"("id","first_name","last_name","email")
VALUES (5,'Cater','Zenke','carter123@gmail.com') ;

INSERT INTO  "people"("id","first_name","last_name","email")
VALUES (6,'Cater','Zenke','carter123@gmail.com') ;

INSERT INTO "organizations" ("id", "name", "date", "country", "location", "website")
VALUES
(1, 'FutureMind Labs', '2015-03-12', 'USA', 'San Francisco, CA', 'https://futuremindlabs.com'),
(2, 'NeuroCore Systems', '2018-07-21', 'Germany', 'Berlin', 'https://neurocoresys.de'),
(3, 'Apex AI Research', '2020-11-05', 'Japan', 'Tokyo', 'https://apexai.jp'),
(4, 'OpenAI', '2015-12-11', 'USA', 'San Francisco, CA', 'https://openai.com'),
(5, 'Anthropic', '2021-05-01', 'USA', 'San Francisco, CA', 'https://www.anthropic.com'),
(6, 'Meta AI', '2013-09-04', 'USA', 'Menlo Park, CA', 'https://ai.meta.com');

INSERT INTO "ai_apps"("id","name","categories","description","released_date","org_id")
VALUES
(1,'Chatgpt','Conversational AI, Generative AI, NLP',
'A large language model developed by OpenAI capable of understanding and generating human-like text.','2022-11-30',4),
(2, 'DALL·E', 'Generative AI, Computer Vision',
'An AI model by OpenAI that creates images from textual descriptions.', '2021-01-05', 4),
(3, 'Claude', 'Conversational AI, Generative AI, NLP',
'A large language model designed for safe and helpful dialogue, developed by Anthropic.', '2023-03-14', 5),
(4, 'LLaMA', 'Large Language Model, Conversational AI, Generative AI',
'A family of large language models designed by Meta AI for research and natural language understanding.', '2023-02-24', 6),
(5, 'NeuroVision', 'Computer Vision, Generative AI',
'An AI platform by NeuroCore Systems that analyzes medical images and generates diagnostic insights using deep learning.',
'2019-08-15', 2),
(6, 'FutureWriter', 'Generative AI, NLP',
'An AI tool by FutureMind Labs that generates creative content, including articles, stories, and marketing copy,using natural language processing.',
'2017-06-10', 1);

INSERT INTO "employment"("id","people_id","org_id","start_date","end_date")
VALUES
(1,1,5,"2020-03-15","2023-08-30"),
(2,1,4,"2024-01-01","2025-02-23"),
(3,4,6,"2015-04-21","2020-09-15"),
(4,2,6,"2020-09-12","2024-03-04"),
(5,4,6,"2017-02-16","2021-04-06");

INSERT INTO "people_ai"("id","person_id","ai_id")
VALUES
(1,1,1),
(2,6,2),
(3,5,1),
(4,1,2),
(5,4,2),
(6,3,5);

SELECT "first_name" FROM "people" WHERE "id" IN (
    SELECT "person_id" FROM "people_ai" WHERE "ai_id" = (
        SELECT "id" FROM "ai_apps" WHERE "name" LIKE "Chatgpt%"
    )
);

SELECT "categories" FROM "ai_apps" WHERE "name" LIKE "claude%";

SELECT "first_name","last_name","name","start_date","end_date" FROM "people"
JOIN "employment" ON "people"."id" = "employment"."people_id"
JOIN "organizations" ON "organizations"."id" = "employment"."org_id";

SELECT "name",COUNT("ai_id") AS "No of users" FROM "ai_apps"
JOIN "people_ai" ON "ai_apps"."id" = "people_ai"."ai_id"
GROUP BY "name"
ORDER BY "name" ASC;

SELECT COUNT(*) AS "Total AI Users" FROM "people";

SELECT "name",COUNT(*) AS "Total employees"  FROM "employment" JOIN "organizations"
ON "employment"."org_id" = "organizations"."id"
WHERE "name" LIKE "Meta%ai%";

SELECT "name" FROM "organizations"
WHERE "country" LIKE "usa%";

SELECT "description" FROM "ai_apps" WHERE "name" LIKE "%futurewriter%";

ALTER TABLE "people" ADD COLUMN "ai_apps_id" INTEGER NOT NULL DEFAULT 0;

UPDATE "people" SET "ai_apps_id" = 1;

UPDATE "people" SET "first_name" = 'Carter' WHERE "first_name" = 'Cater';

UPDATE "organizations" SET "website" = 'https://ais.meta.com' WHERE "name" LIKE "%meta%ai%";

UPDATE "people" SET "ai_apps_id" = 5 WHERE "id" = 3;
UPDATE "people" SET "ai_apps_id" = 1 WHERE "id" = 5;
UPDATE "people" SET "ai_apps_id" = 2 WHERE "id" = 6;

BEGIN TRANSACTION;
DELETE FROM "people_ai" WHERE "person_id" IN (
    SELECT "id" FROM "people" WHERE "first_name" LIKE "Carter%"
)
AND "ai_id" IN (
    SELECT "id" FROM "ai_apps" WHERE "name" LIKE "Neurovision"
);
DELETE FROM "people" WHERE "first_name" LIKE "Carter%" AND "ai_apps_id" IN (
    SELECT "id" FROM "ai_apps" WHERE "name" LIKE "Neurovision"
);
COMMIT;
