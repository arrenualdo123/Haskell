ganador :: Int -> Int -> String

ganador 1 1 = "Empate (Piedra vs Piedra)"
ganador 2 2 = "Empate (Papel vs Papel)"
ganador 3 3 = "Empate (Tijeras vs Tijeras)"

ganador 1 3 = "Jugador 1 gana (Piedra vence Tijeras)"
ganador 3 1 = "Jugador 2 gana (Piedra vence Tijeras)"

ganador 2 1 = "Jugador 1 gana (Papel vence Piedra)"
ganador 1 2 = "Jugador 2 gana (Papel vence Piedra)"

ganador 3 2 = "Jugador 1 gana (Tijeras vence Papel)"
ganador 2 3 = "Jugador 2 gana (Tijeras vence Papel)"

ganador _ _ = "Entrada inválida (Usa solo 1, 2 o 3)"

main :: IO ()
main = do
    putStrLn "--- Juego: Piedra (1), Papel (2), Tijeras (3) ---"
    
    putStrLn "Jugada Jugador 1: "
    input1 <- getLine
    let j1 = read input1 :: Int
    
    putStrLn "Jugada Jugador 2: "
    input2 <- getLine
    let j2 = read input2 :: Int
    
    putStrLn $ "Resultado: " ++ ganador j1 j2