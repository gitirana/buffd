BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "pending_registration" (
    "id" bigserial PRIMARY KEY,
    "email" text NOT NULL,
    "birthDate" timestamp without time zone NOT NULL,
    "termsVersion" text NOT NULL,
    "privacyVersion" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "pending_registration_email_idx" ON "pending_registration" USING btree ("email");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "profile" (
    "id" bigserial PRIMARY KEY,
    "authUserId" uuid NOT NULL,
    "username" text NOT NULL,
    "usernameLower" text NOT NULL,
    "bio" text,
    "avatarPath" text,
    "visibility" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL,
    "updatedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "profile_auth_user_id_idx" ON "profile" USING btree ("authUserId");
CREATE UNIQUE INDEX "profile_username_lower_idx" ON "profile" USING btree ("usernameLower");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "profile_platform" (
    "id" bigserial PRIMARY KEY,
    "profileId" bigint NOT NULL,
    "platform" text NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "profile_platform_profile_platform_idx" ON "profile_platform" USING btree ("profileId", "platform");

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "profile"
    ADD CONSTRAINT "profile_fk_0"
    FOREIGN KEY("authUserId")
    REFERENCES "serverpod_auth_core_user"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;

--
-- ACTION CREATE FOREIGN KEY
--
ALTER TABLE ONLY "profile_platform"
    ADD CONSTRAINT "profile_platform_fk_0"
    FOREIGN KEY("profileId")
    REFERENCES "profile"("id")
    ON DELETE CASCADE
    ON UPDATE NO ACTION;


--
-- MIGRATION VERSION FOR buffd
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('buffd', '20261206202401008', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261206202401008', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260924105232991', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260924105232991', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261015164015382', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261015164015382', "timestamp" = now();


COMMIT;
