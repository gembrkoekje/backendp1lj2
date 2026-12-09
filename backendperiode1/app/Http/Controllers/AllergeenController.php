<?php

namespace App\Http\Controllers;

use App\Models\AllergeenModel;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Log;
use Illuminate\Support\Facades\Validator;
use PDOException;

class AllergeenController extends Controller
{
    private AllergeenModel $allergeenModel;

    public function __construct()
    {
        $this->allergeenModel = new AllergeenModel();
    }

    /**
     * Toont het scherm Overzicht Allergenen (Wireframe-02).
     * Met de keuzelijst kan op één allergeen worden geselecteerd.
     */
    public function index(Request $request)
    {
        $validator = Validator::make(
            $request->only('allergeenId'),
            ['allergeenId' => ['nullable', 'integer', 'min:1']],
            [
                'allergeenId.integer' => 'Kies een geldig allergeen uit de keuzelijst.',
                'allergeenId.min' => 'Kies een geldig allergeen uit de keuzelijst.',
            ],
        );

        if ($validator->fails()) {
            return redirect()->route('allergeen.index')->withErrors($validator);
        }

        $allergeenId = $request->filled('allergeenId') ? (int) $request->input('allergeenId') : null;

        try {
            $allergenen = $this->allergeenModel->getAllergenen();

            if ($allergeenId !== null && ! collect($allergenen)->contains('Id', $allergeenId)) {
                return redirect()
                    ->route('allergeen.index')
                    ->withErrors(['allergeenId' => 'Het gekozen allergeen bestaat niet.']);
            }

            $producten = $this->pagineer(
                $this->allergeenModel->getAantalProductenMetAllergenen($allergeenId),
                fn (int $limit, int $offset) => $this->allergeenModel->getProductenMetAllergenen($allergeenId, $limit, $offset),
            )->withQueryString();
        } catch (PDOException $exception) {
            Log::error('Overzicht Allergenen kon niet geladen worden: '.$exception->getMessage());

            return redirect()
                ->route('dashboard')
                ->with('error', 'Door een technische storing kan het overzicht allergenen niet worden getoond.');
        }

        return view('allergeen.index', [
            'title' => 'Overzicht Allergenen',
            'allergenen' => $allergenen,
            'gekozenAllergeenId' => $allergeenId,
            'producten' => $producten,
        ]);
    }

    /**
     * Toont het scherm Overzicht leverancier gegevens van het gekozen product (Wireframe-03 / 04).
     */
    public function leverancier(int $productId)
    {
        try {
            $leverancier = $this->allergeenModel->getLeverancierGegevensByProductId($productId);
        } catch (PDOException $exception) {
            Log::error('Leverancier van product '.$productId.' kon niet geladen worden: '.$exception->getMessage());
            $leverancier = false;
        }

        if (! $leverancier) {
            return redirect()
                ->route('allergeen.index')
                ->with('error', 'Er zijn geen leveranciergegevens gevonden voor dit product.');
        }

        return view('allergeen.leverancier', [
            'title' => 'Overzicht leverancier gegevens',
            'leverancier' => $leverancier,
            'heeftAdres' => $leverancier->Stad !== null,
        ]);
    }
}
