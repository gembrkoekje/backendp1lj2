<x-app-layout>
    <x-slot name="header">
        <h2 class="font-semibold text-xl text-gray-800 leading-tight">
            {{ __('Homepagina') }}
        </h2>
    </x-slot>

    <div class="py-12">
        <div class="max-w-7xl mx-auto sm:px-6 lg:px-8">
            <div class="bg-white overflow-hidden shadow-sm sm:rounded-lg">
                <div class="p-6 text-gray-900">
                    @if (session('error'))
                        <div class="mb-4 border border-red-700 bg-red-100 text-red-800 px-4 py-2">{{ session('error') }}</div>
                    @endif

                    {{ __("You're logged in!") }} Rol: {{ ucfirst(Auth::user()->rolename) }}

                    @if (Auth::user()->magMagazijnZien())
                        <br>
                        <a href="{{ route('magazijn.index') }}" class="text-blue-600 underline">Overzicht Magazijn Jamin</a>
                        <br>
                        <a href="{{ route('leverancier.index') }}" class="text-blue-600 underline">Overzicht Leveranciers</a>
                    @endif

                    @if (Auth::user()->magLeveranciersWijzigen())
                        <br>
                        <a href="{{ route('leverancier.wijzigen.index') }}" class="text-blue-600 underline">Wijzigen Leveranciers</a>
                    @endif

                    @if (Auth::user()->magAllergenenZien())
                        <br>
                        <a href="{{ route('allergeen.index') }}" class="text-blue-600 underline">Overzicht Allergenen</a>
                    @endif
                </div>
            </div>
        </div>
    </div>
</x-app-layout>
