# CSVTex: Konvertilo de CSV al LaTeX-Tabelo

Malpeza Haskell-ilo desegnita por konverti normajn `.csv`-dosierojn al profesie formatitaj LaTeX-medioj `tabular`. Ĉi tiu ilo estis evoluigita por simpligi la inkludon de simulaj datumoj en akademiajn artikolojn.

## Karakterizaĵoj
- **Aŭtomata Trovado de Kaplinio**: Uzas la unuan vicon de la CSV kiel la tabelan kaplinion.
- **Eskapado de LaTeX-Specialaj Signoj**: Aŭtomate traktas signojn kiel `_`, `&`, `%`, `$`, kaj `#` por malhelpi erarojn dum LaTeX-kompilado.
- **Adaptebla Medio**: Generas norman blokon `table` kaj `tabular` kun horizontalaj linioj (`\hline`).

## Uzado
### 1. Uzante la Haskell-Interpretilon (Neniu kompilado necesas)
```bash
runghc csv_to_latex.hs data.csv
```

### 2. Uzante la Kompilitan Binarajon
```bash
./csv2tex data.csv
```

## Enigo/Eligo
- **Enigo**: Norma komo-disigita valor-dosiero (`.csv`).
- **Eligo**: LaTeX-dosiero (`.tex`) kun la sama bazo-nomo, enhavanta tuj uzeblan tabelan medion.

## Postuloj
- **GHC (Glasgow Haskell Compiler)**: Por kompili aŭ ruligi la skripton.
