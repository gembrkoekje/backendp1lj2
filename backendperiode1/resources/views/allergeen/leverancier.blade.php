<x-app-layout>
    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg">
                <div class="p-6 text-gray-900">
                    <h1 class="text-2xl mb-2 pb-1 border-b-2 border-gray-800 inline-block">{{ $title }}</h1>

                    <p class="mb-6">Product: {{ $leverancier->ProductNaam }}</p>

                    <table class="min-w-full border border-gray-800">
                        <thead>
                            <tr>
                                <th class="border border-gray-800 px-4 py-2 text-left font-normal">Naam Leverancier</th>
                                <th class="border border-gray-800 px-4 py-2 text-left font-normal">Contactpersoon</th>
                                <th class="border border-gray-800 px-4 py-2 text-left font-normal">Mobiel</th>
                                <th class="border border-gray-800 px-4 py-2 text-left font-normal">Stad</th>
                                <th class="border border-gray-800 px-4 py-2 text-left font-normal">Straat</th>
                                <th class="border border-gray-800 px-4 py-2 text-left font-normal">Huisnummer</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td class="border border-gray-800 px-4 py-2">{{ $leverancier->LeverancierNaam }}</td>
                                <td class="border border-gray-800 px-4 py-2">{{ $leverancier->ContactPersoon }}</td>
                                <td class="border border-gray-800 px-4 py-2">{{ $leverancier->Mobiel }}</td>
                                @if ($heeftAdres)
                                    <td class="border border-gray-800 px-4 py-2">{{ $leverancier->Stad }}</td>
                                    <td class="border border-gray-800 px-4 py-2">{{ $leverancier->Straat }}</td>
                                    <td class="border border-gray-800 px-4 py-2">{{ $leverancier->Huisnummer }}</td>
                                @else
                                    <td colspan="3" class="border border-gray-800 px-4 py-2 text-center">
                                        Er zijn geen adresgegevens bekend
                                    </td>
                                @endif
                            </tr>
                        </tbody>
                    </table>

                    <div class="flex justify-end gap-2 mt-4">
                        <a href="{{ url()->previous() === url()->current() ? route('allergeen.index') : url()->previous() }}"
                           class="border border-gray-800 px-6 py-1 hover:bg-gray-100">Terug</a>
                        <a href="{{ route('dashboard') }}" class="border border-gray-800 px-6 py-1 hover:bg-gray-100">Home</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</x-app-layout>
