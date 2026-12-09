<?php

namespace Tests\Unit;

use App\Models\AllergeenModel;
use PDO;
use PDOStatement;
use Tests\TestCase;

class AllergeenModelTest extends TestCase
{
    /**
     * Unit-test 1 (scenario_01): getProductenMetAllergenen roept de stored procedure aan
     * met het gekozen allergeen (Lactose = 4) en geeft alleen de producten met Lactose terug.
     */
    public function test_get_producten_met_allergenen_filtert_op_het_gekozen_allergeen(): void
    {
        $gebonden = [];
        $lactoseProducten = [
            (object) ['ProductId' => 3, 'ProductNaam' => 'Honingdrop', 'AllergeenNaam' => 'Lactose'],
            (object) ['ProductId' => 12, 'ProductNaam' => 'Kruis Drop', 'AllergeenNaam' => 'Lactose'],
            (object) ['ProductId' => 13, 'ProductNaam' => 'Zoute Ruitjes', 'AllergeenNaam' => 'Lactose'],
        ];

        $statement = $this->createMock(PDOStatement::class);
        $statement->method('bindValue')->willReturnCallback(
            function (string $parameter, mixed $waarde) use (&$gebonden): bool {
                $gebonden[$parameter] = $waarde;

                return true;
            }
        );
        $statement->expects($this->once())->method('execute')->willReturn(true);
        $statement->method('fetchAll')->willReturn($lactoseProducten);

        $pdo = $this->createMock(PDO::class);
        $pdo->expects($this->once())
            ->method('prepare')
            ->with($this->stringContains('CALL spGetProductenMetAllergenen('))
            ->willReturn($statement);

        $resultaat = (new AllergeenModel($pdo))->getProductenMetAllergenen(4, 4, 0);

        $this->assertSame([':allergeenId' => 4, ':limit' => 4, ':offset' => 0], $gebonden);
        $this->assertCount(3, $resultaat);
        $this->assertSame('Kruis Drop', $resultaat[1]->ProductNaam);
    }

    /**
     * Unit-test 2 (scenario_03): getLeverancierGegevensByProductId geeft de leverancier
     * van Drop ninja's terug zonder adresgegevens (Stad, Straat en Huisnummer zijn null).
     */
    public function test_get_leverancier_gegevens_geeft_leverancier_zonder_adresgegevens(): void
    {
        $statement = $this->createStub(PDOStatement::class);
        $statement->method('execute')->willReturn(true);
        $statement->method('fetch')->willReturn((object) [
            'ProductNaam' => "Drop ninja's",
            'LeverancierNaam' => 'Hom Ken Food',
            'ContactPersoon' => 'Hom Ken',
            'Mobiel' => '06-23458477',
            'Stad' => null,
            'Straat' => null,
            'Huisnummer' => null,
        ]);

        $pdo = $this->createStub(PDO::class);
        $pdo->method('prepare')->willReturn($statement);

        $leverancier = (new AllergeenModel($pdo))->getLeverancierGegevensByProductId(14);

        $this->assertSame('Hom Ken Food', $leverancier->LeverancierNaam);
        $this->assertNull($leverancier->Stad);
        $this->assertNull($leverancier->Straat);
        $this->assertNull($leverancier->Huisnummer);
    }
}
