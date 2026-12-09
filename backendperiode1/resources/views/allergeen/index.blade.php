<x-app-layout>
    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg">
                <div class="p-6 text-gray-900">
                    <h1 class="text-2xl mb-6 pb-1 border-b-2 border-gray-800 inline-block">{{ $title }}</h1>

                    @if (session('error'))
                        <div class="mb-4 border border-red-700 bg-red-100 text-red-800 px-4 py-2">{{ session('error') }}</div>
                    @endif

                    <form method="GET" action="{{ route('allergeen.index') }}" class="flex items-center gap-4 mb-2">
                        <label for="allergeenId">Allergeen:</label>
                        <select id="allergeenId" name="allergeenId" class="border border-gray-800 py-1 pr-8">
                            <option value="">Alle allergenen</option>
                            @foreach ($allergenen as $allergeen)
                                <option value="{{ $allergeen->Id }}" @selected($gekozenAllergeenId === $allergeen->Id)>
                                    {{ $allergeen->Naam }}
                                </option>
                            @endforeach
                        </select>
                        <button type="submit" class="border border-gray-800 px-6 py-1 hover:bg-gray-100">Maak selectie</button>
                    </form>

                    @error('allergeenId')
                        <p class="text-red-700 mb-2">{{ $message }}</p>
                    @enderror

                    <table class="min-w-full border border-gray-800 mt-4">
                        <thead>
                            <tr>
                                <th class="border border-gray-800 px-4 py-2 text-left font-normal">Naam Product</th>
                                <th class="border border-gray-800 px-4 py-2 text-left font-normal">Naam Allergeen</th>
                                <th class="border border-gray-800 px-4 py-2 text-left font-normal">Omschrijving</th>
                                <th class="border border-gray-800 px-4 py-2 text-left font-normal">Aantal Aanwezig</th>
                                <th class="border border-gray-800 px-4 py-2 text-center font-normal">Info</th>
                            </tr>
                        </thead>
                        <tbody>
                            @forelse ($producten as $product)
                                <tr>
                                    <td class="border border-gray-800 px-4 py-2">{{ $product->ProductNaam }}</td>
                                    <td class="border border-gray-800 px-4 py-2">{{ $product->AllergeenNaam }}</td>
                                    <td class="border border-gray-800 px-4 py-2">{{ $product->Omschrijving }}</td>
                                    <td class="border border-gray-800 px-4 py-2">{{ $product->AantalAanwezig ?? 'Niet op voorraad' }}</td>
                                    <td class="border border-gray-800 px-4 py-2 text-center">
                                        <a href="{{ route('allergeen.leverancier', $product->ProductId) }}"
                                           title="Leverancier gegevens van {{ $product->ProductNaam }}"
                                           class="text-xl font-bold text-blue-700 hover:underline">?</a>
                                    </td>
                                </tr>
                            @empty
                                <tr>
                                    <td colspan="5" class="border border-gray-800 px-4 py-2 text-center">
                                        Er zijn geen producten gevonden met dit allergeen
                                    </td>
                                </tr>
                            @endforelse
                        </tbody>
                    </table>

                    {{ $producten->links('pagination.jamin') }}

                    <div class="flex justify-end mt-4">
                        <a href="{{ route('dashboard') }}" class="border border-gray-800 px-6 py-1 hover:bg-gray-100">Home</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</x-app-layout>
