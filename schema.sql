CREATE TABLE "people"(
    "id" INT NOT NULL,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "email" TEXT NOT NULL,
    PRIMARY KEY("id")
);

CREATE TABLE "organizations"(
    "id" INT NOT NULL,
    "name" TEXT NOT NULL,
    "date" TEXT NOT NULL,
    "country" TEXT NOT NULL,
    "location" TEXT NOT NULL,
    "website" TEXT,
    PRIMARY KEY("id")
);

CREATE TABLE "ai_apps"(
    "id" INT NOT NULL,
    "name" TEXT NOT NULL,
    "categories" TEXT NOT NULL,
    "description" TEXT NOT NULL,
    "released_date" TEXT NOT NULL,
    "org_id" INT NOT NULL,
    PRIMARY KEY("id"),
    FOREIGN KEY("org_id") REFERENCES "organizations"("id")
);

CREATE TABLE "employment"(
    "id" INT NOT NULL,
    "people_id" INT NOT NULL,
    "org_id" INT NOT NULL,
    "start_date" TEXT NOT NULL,
    "end_date" TEXT NOT NULL,
    PRIMARY KEY("id"),
    FOREIGN KEY("people_id") REFERENCES "people"("id"),
    FOREIGN KEY("org_id") REFERENCES "organizations"("id")
);

CREATE TABLE "people_ai"(
    "id" INT NOT NULL,
    "person_id" INT NOT NULL,
    "ai_id" INT NOT NULL,
    PRIMARY KEY("id"),
    FOREIGN KEY("person_id") REFERENCES "people"("id"),
    FOREIGN KEY("ai_id") REFERENCES "ai_apps"("id")
);

CREATE VIEW "ai_name" AS
SELECT "id","name","categories" FROM "ai_apps";

CREATE VIEW "ai_users" AS
SELECT "name",COUNT("ai_id") AS "No of users" FROM "ai_apps"
JOIN "people_ai" ON "ai_apps"."id" = "people_ai"."ai_id"
GROUP BY "name"
ORDER BY "name" ASC;

CREATE VIEW "total_users" AS
SELECT COUNT(*) AS "Total AI Users" FROM "people";

CREATE INDEX "idx_employment_personid" ON "employment"("people_id");
CREATE INDEX "idx_employment_orgid" ON "employment"("org_id");
CREATE INDEX "idx_employment_date" ON "employment"("start_date","end_date");
CREATE INDEX "idx_ai_id" ON "people_ai"("ai_id","person_id");
CREATE INDEX "idx_apps_name" ON "ai_apps"("name");
CREATE INDEX "idx_organizations_name" ON "organizations"("name");
