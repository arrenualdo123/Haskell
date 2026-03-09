divisores :: Int -> [Int]
divisores n = [d | d <- [1..n], n `mod` d == 0]

divisoresPropios :: Int -> [Int]
divisoresPropios n = [d | d <- divisores n, d < n]

sumarLista :: [Int] -> Int
sumarLista [] = 0
sumarLista (x:xs) = x + sumarLista xs

clasificar :: Int -> String
clasificar n
    | suma == n = "Perfecto"
    | suma < n  = "Deficiente"
    | suma > n  = "Abundante"
    | otherwise = "Error"
    where suma = sumarLista (divisoresPropios n)

resultado :: Int -> IO ()
resultado n = do
    let divs = divisoresPropios n
    let suma = sumarLista divs
    let tipo = clasificar n 
    putStrLn (show n ++ " es un número " ++ tipo ++ 
              " (divisores propios: " ++ show divs ++ 
              ", suma de ellos: " ++ show suma ++ ")")

main :: IO ()
main = do
    putStrLn "--- Clasificador de Números ---"
    putStrLn "Ingrese un número entero:"
    input <- getLine
    let numero = read input :: Int
    resultado numero