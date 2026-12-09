<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Support\Facades\DB;

return new class extends Migration
{
    /**
     * Zet de testdata van opdracht 4 in de database en maakt de stored procedures
     * voor de user story Overzicht Allergenen aan.
     */
    public function up(): void
    {
        // De Jamin-tabellen opnieuw aanmaken met de nieuwe testdata (Drop ninja's, Hom Ken Food)
        DB::unprepared(file_get_contents(database_path('migrations/database_jamin.sql')));

        // spGetLeverancierDetailsById gebruikt nu een LEFT JOIN op Contact (ContactId mag NULL zijn)
        $this->voerSqlBestandUit('sp_wijzigen_leverancier.sql');
        $this->voerSqlBestandUit('sp_overzicht_allergenen.sql');
    }

    /**
     * Verwijdert de stored procedures weer.
     */
    public function down(): void
    {
        DB::unprepared('DROP PROCEDURE IF EXISTS spGetAllergenen');
        DB::unprepared('DROP PROCEDURE IF EXISTS spCountProductenMetAllergenen');
        DB::unprepared('DROP PROCEDURE IF EXISTS spGetProductenMetAllergenen');
        DB::unprepared('DROP PROCEDURE IF EXISTS spGetLeverancierGegevensByProductId');
    }

    /**
     * Voert een SQL-bestand met stored procedures uit.
     */
    private function voerSqlBestandUit(string $bestand): void
    {
        $sql = file_get_contents(database_path('migrations/'.$bestand));

        // DELIMITER en USE zijn client-commando's (MySQL Workbench), die halen we eruit
        $sql = preg_replace('/^\s*(DELIMITER|USE)\b.*$/mi', '', $sql);

        foreach (explode('$$', $sql) as $statement) {
            if (trim(preg_replace('/^\s*--.*$/m', '', $statement)) !== '') {
                DB::unprepared($statement);
            }
        }
    }
};
