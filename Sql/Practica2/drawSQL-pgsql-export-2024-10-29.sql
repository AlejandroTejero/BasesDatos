CREATE TABLE "Client"(
    "clientNo" VARCHAR(255) NOT NULL,
    "cName" VARCHAR(255) NOT NULL
);
ALTER TABLE
    "Client" ADD PRIMARY KEY("clientNo");
CREATE TABLE "Rental"(
    "clientNo" VARCHAR(255) NOT NULL,
    "propertyNo" VARCHAR(255) NOT NULL,
    "rentStart" DATE NOT NULL,
    "rentFinish" DATE NOT NULL
);
ALTER TABLE
    "Rental" ADD PRIMARY KEY("clientNo");
ALTER TABLE
    "Rental" ADD PRIMARY KEY("propertyNo");
CREATE TABLE "PropertyOwner"(
    "propertyNo" VARCHAR(255) NOT NULL,
    "pAddress" VARCHAR(255) NOT NULL,
    "rent" INTEGER NOT NULL,
    "ownerNo" VARCHAR(255) NOT NULL,
    "oName" VARCHAR(255) NOT NULL
);
ALTER TABLE
    "PropertyOwner" ADD PRIMARY KEY("propertyNo");
ALTER TABLE
    "Rental" ADD CONSTRAINT "rental_propertyno_foreign" FOREIGN KEY("propertyNo") REFERENCES "PropertyOwner"("propertyNo");
ALTER TABLE
    "Rental" ADD CONSTRAINT "rental_clientno_foreign" FOREIGN KEY("clientNo") REFERENCES "Client"("clientNo");