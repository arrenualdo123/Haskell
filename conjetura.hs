generarPares :: Int -> Int -> [Int]
generarPares inicio fin 
    | inicio > fin = []
    | inicio <= 2 = generarPares (inicio + 1) fin
    | inicio `mod` 2 == 0 = inicio : generarPares (inicio + 2) fin
    | otherwise = generarPares (inicio + 1) fin

esPrimo :: Int -> Bool
esPrimo n 
    | n < 2 = False
    | otherwise = divisores n 2
    where
        divisores n d
            | d * d > n = True
            | n `mod` d == 0 = False
            | otherwise = divisores n (d + 1)

encontrarPareja :: Int -> Int -> (Int, Int)
encontrarPareja n p 
    | esPrimo p && esPrimo (n - p) = (p, n - p)
    | otherwise = encontrarPareja n (p + 1)

resultado :: [Int] -> IO ()
resultado [] = return ()
resultado (x:xs) = do
    let (p1, p2) = encontrarPareja x 2
    putStrLn $ show x ++ " = " ++ show p1 ++ " + " ++ show p2
    resultado xs

main :: IO ()
main = do

    putStrLn "Ingresa el inicio del rango: "
    startInput <- getLine
    let start = read startInput :: Int
    putStrLn "Ingresa el fin del rango: "
    endInput <- getLine
    let end = read endInput :: Int

    let pares = generarPares start end
    putStrLn "\nResultados:"
    resultado pares
