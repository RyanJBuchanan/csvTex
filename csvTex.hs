import System.Environment (getArgs)
import Data.List (intercalate)
import System.FilePath (replaceExtension, takeFileName)

-- 1. Escape LaTeX Special Characters
escapeLaTeX :: String -> String
escapeLaTeX = concatMap escapeChar
  where
    escapeChar '_'  = "\\_"
    escapeChar '&'  = "\\&"
    escapeChar '%'  = "\\%"
    escapeChar '$'  = "\\$"
    escapeChar '#'  = "\\#"
    escapeChar '{'  = "\\{"
    escapeChar '}'  = "\\}"
    escapeChar '~'  = "\\textasciitilde{}"
    escapeChar '^'  = "\\textasciicircum{}"
    escapeChar '\\' = "\\textbackslash{}"
    escapeChar c    = [c]

-- 2. Convert CSV Row to LaTeX Row
-- Uses '&' as separator and '\\\\' as line end
formatRow :: [String] -> String
formatRow cells = intercalate " & " (map escapeLaTeX cells) ++ " \\\\"

-- 3. Generate the LaTeX Table String
generateTable :: String -> [[String]] -> String
generateTable fileName (header:rows) = unlines
    [ "\\begin{table}[h!]"
    , "\\centering"
    , "\\caption{Simulation Data from " ++ escapeLaTeX fileName ++ "}"
    , "\\begin{tabular}{|" ++ concat (replicate (length header) "l|") ++ "}"
    , "\\hline"
    , formatRow header
    , "\\hline"
    , unlines (map formatRow rows)
    , "\\hline"
    , "\\end{tabular}"
    , "\\end{table}"
    ]
generateTable _ [] = "%% Empty CSV File"

-- 4. Main Loop: Parse File and Write Output
main :: IO ()
main = do
    args <- getArgs
    case args of
        [inputPath] -> do
            content <- readFile inputPath
            let rows = map (splitBy ',') (lines content)
            let fileName = takeFileName inputPath
            let latexContent = generateTable fileName rows
            let outputPath = replaceExtension inputPath ".tex"
            writeFile outputPath latexContent
            putStrLn $ "Successfully converted " ++ inputPath ++ " to " ++ outputPath
        _ -> putStrLn "Usage: runghc csv_to_latex.hs <input.csv>"

-- Helper: Split String by Char
splitBy :: Char -> String -> [String]
splitBy _ "" = []
splitBy c s = 
    let (left, right) = break (== c) s
    in left : case right of
                [] -> []
                (_:rest) -> splitBy c rest
