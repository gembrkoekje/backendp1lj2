<?php

namespace App\Models;

use Illuminate\Support\Facades\DB;
use PDO;

class AllergeenModel
{
    private PDO $pdo;

    /**
     * Zonder PDO-object wordt de standaard databaseverbinding gebruikt.
     * Voor de unit-tests kan een mock van PDO worden meegegeven.
     */
    public function __construct(?PDO $pdo = null)
    {
        $this->pdo = $pdo ?? DB::connection()->getPdo();
    }

    /**
     * Haalt alle actieve allergenen op voor de keuzelijst.
     */
    public function getAllergenen(): array
    {
        $statement = $this->pdo->prepare('CALL spGetAllergenen()');
        $statement->execute();

        $result = $statement->fetchAll(PDO::FETCH_OBJ);
        $statement->closeCursor();

        return $result;
    }

    /**
     * Telt het aantal producten met allergenen. Zonder allergeenId worden alle allergenen meegeteld.
     */
    public function getAantalProductenMetAllergenen(?int $allergeenId): int
    {
        $statement = $this->pdo->prepare('CALL spCountProductenMetAllergenen(:allergeenId)');
        $this->bindAllergeenId($statement, $allergeenId);
        $statement->execute();

        $result = $statement->fetch(PDO::FETCH_OBJ);
        $statement->closeCursor();

        return $result ? (int) $result->Totaal : 0;
    }

    /**
     * Haalt één pagina producten met allergenen op, gesorteerd op naam product (A-Z).
     * Zonder allergeenId worden de producten met alle allergenen opgehaald.
     */
    public function getProductenMetAllergenen(?int $allergeenId, int $limit, int $offset): array
    {
        $statement = $this->pdo->prepare('CALL spGetProductenMetAllergenen(:allergeenId, :limit, :offset)');
        $this->bindAllergeenId($statement, $allergeenId);
        $statement->bindValue(':limit', $limit, PDO::PARAM_INT);
        $statement->bindValue(':offset', $offset, PDO::PARAM_INT);
        $statement->execute();

        $result = $statement->fetchAll(PDO::FETCH_OBJ);
        $statement->closeCursor();

        return $result;
    }

    /**
     * Haalt de leverancier van het product op met de contactgegevens.
     * Heeft de leverancier geen contactgegevens, dan zijn Stad, Straat en Huisnummer null.
     */
    public function getLeverancierGegevensByProductId(int $productId): object|false
    {
        $statement = $this->pdo->prepare('CALL spGetLeverancierGegevensByProductId(:productId)');
        $statement->bindValue(':productId', $productId, PDO::PARAM_INT);
        $statement->execute();

        $result = $statement->fetch(PDO::FETCH_OBJ);
        $statement->closeCursor();

        return $result;
    }

    /**
     * Bindt het allergeenId, of NULL als er geen allergeen is gekozen.
     */
    private function bindAllergeenId(\PDOStatement $statement, ?int $allergeenId): void
    {
        $statement->bindValue(
            ':allergeenId',
            $allergeenId,
            $allergeenId === null ? PDO::PARAM_NULL : PDO::PARAM_INT,
        );
    }
}
