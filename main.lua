local RESET = "\27[0m"
local VERMELHO = "\27[31m"
local VERDE = "\27[32m"
local AZUL = "\27[34m"

local hello = "Hello, World!"
local cores = {VERMELHO, VERDE, AZUL}

for i = 1, 3 do
    print(cores[i] .. hello .. RESET)
end


