-- Tabuleiro com casas de entrada coloridas para 4 jogadores

local TAMANHO_CASA = 80
local LINHAS = 6
local COLUNAS = 6

-- Cores ANSI para terminal (opcional) + cores RGB para gráfico
local CORES = {
    RESET = "\27[0m",
    VERMELHO = "\27[31m",
    VERDE = "\27[32m",
    AZUL = "\27[34m",
    AMARELO = "\27[33m"
}

-- Cores RGB para LÖVE (0 a 1)
local CORES_RGB = {
    [1] = {1, 0, 0},   -- vermelho → jogador 1
    [2] = {0, 0, 1},   -- azul    → jogador 2
    [3] = {0, 1, 0},   -- verde   → jogador 3
    [4] = {1, 1, 0}    -- amarelo → jogador 4
}

-- Definir casas de entrada (linha, coluna) para cada jogador
local CASAS_ENTRADA = {
    [1] = { linha = 1, coluna = 1 },  -- canto superior esquerdo
    [2] = { linha = 1, coluna = 6 },  -- canto superior direito
    [3] = { linha = 6, coluna = 1 },  -- canto inferior esquerdo
    [4] = { linha = 6, coluna = 6 }   -- canto inferior direito
}

-- Estado do jogo
local estado = {
    turno_atual = 1,
    jogadores = {
        { id = 1, nome = "Jogador 1", cor = CORES_RGB[1] },
        { id = 2, nome = "Jogador 2", cor = CORES_RGB[2] },
        { id = 3, nome = "Jogador 3", cor = CORES_RGB[3] },
        { id = 4, nome = "Jogador 4", cor = CORES_RGB[4] }
    }
}

function love.load()
    print(CORES.VERMELHO .. "Iniciando jogo..." .. CORES.RESET)
    print("Casas de entrada definidas para 4 jogadores.")
end

function love.draw()
    -- Fundo escuro
    love.graphics.setBackgroundColor(0.1, 0.1, 0.15)

    -- Desenha o tabuleiro
    for linha = 1, LINHAS do
        for coluna = 1, COLUNAS do
            local x = (coluna - 1) * TAMANHO_CASA + 50
            local y = (linha - 1) * TAMANHO_CASA + 50

            -- Verifica se é casa de entrada
            local eh_entrada = false
            local cor_casa = {0.3, 0.3, 0.3}  -- cinza padrão

            for jogador_id, pos in ipairs(CASAS_ENTRADA) do
                if linha == pos.linha and coluna == pos.coluna then
                    eh_entrada = true
                    cor_casa = CORES_RGB[jogador_id]
                    break
                end
            end

            -- Desenha a casa
            love.graphics.setColor(cor_casa)
            love.graphics.rectangle("fill", x, y, TAMANHO_CASA, TAMANHO_CASA)

            -- Borda
            love.graphics.setColor(0.1, 0.1, 0.1)
            love.graphics.setLineWidth(2)
            love.graphics.rectangle("line", x, y, TAMANHO_CASA, TAMANHO_CASA)

            -- Número da casa (opcional)
            love.graphics.setColor(1, 1, 1)
            love.graphics.printf(
                linha .. "," .. coluna,
                x, y + TAMANHO_CASA / 2 - 10,
                TAMANHO_CASA, "center"
            )
        end
    end

    -- Mostra de quem é o turno
    local jogador_atual = estado.jogadores[estado.turno_atual]
    love.graphics.setColor(1, 1, 1)
    love.graphics.printf(
        "👉 TURNO: " .. jogador_atual.nome,
        50, 50 + LINHAS * TAMANHO_CASA + 20,
        700, "center"
    )
end

function love.mousepressed(x, y, botao)
    if botao == 1 then
        -- Converte clique em coordenada de casa
        local coluna = math.floor((x - 50) / TAMANHO_CASA) + 1
        local linha = math.floor((y - 50) / TAMANHO_CASA) + 1

        -- Verifica se está dentro do tabuleiro
        if linha >= 1 and linha <= LINHAS and coluna >= 1 and coluna <= COLUNAS then
            print("Clicou na casa: linha " .. linha .. ", coluna " .. coluna)

            -- Verifica se é casa de entrada de alguém
            for jogador_id, pos in ipairs(CASAS_ENTRADA) do
                if linha == pos.linha and coluna == pos.coluna then
                    print("🎯 Casa de entrada do Jogador " .. jogador_id)
                    return
                end
            end
        end
    end
end