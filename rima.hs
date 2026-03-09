final :: String -> String
final verso = reverse (take 2 (reverse (last (words verso))))

clasificar :: [String] -> String
clasificar [s1, s2, s3, s4]
    | s1 == s2 && s2 == s3 && s3 == s4 = "Rima Continua (AAAA)"
    | s1 == s2 && s3 == s4             = "Rima Gemela (AABB)"
    | s1 == s4 && s2 == s3             = "Rima Abrazada (ABBA)"
    | s1 == s3 && s2 == s4             = "Rima Alternada (ABAB)"
    | otherwise                        = "Rima Libre"

main :: IO ()
main = do 
    putStrLn "Ingrese los 4 versos uno por uno:"
    v1 <- getLine
    v2 <- getLine
    v3 <- getLine
    v4 <- getLine

    let sonidos = [final v1, final v2, final v3, final v4]

    putStrLn $ "Sonidos detectados: " ++ show sonidos
    putStrLn $ "La clasificacion es: " ++ clasificar sonidos