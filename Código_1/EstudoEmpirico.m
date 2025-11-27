%------------------------------------------------------------------
%% Estudo Empírico:
%------------------------------------------------------------------
function EstudoEmpirico()
    tamanhos = [40, 80, 160, 320, 640]; 
    densidade = 0.5; 
    resultados = zeros(size(tamanhos)); 
    
    for i = 1:length(tamanhos)
        n = tamanhos(i);
        M = gerar_grafo(n, densidade);
        
        tic;
        % Usar diretamente a função Bellman-Ford que já está dentro de 'caminhoMaisCurto'
        caminho_mais_curto = caminhoMaisCurto(M, 1, n, n);
        tempo_execucao = toc;
        resultados(i) = tempo_execucao;
        
        fprintf('Tamanho do Grafo |V| %d: Tempo de execução = %.6f segundos\n', n, tempo_execucao);
        fprintf('  -> Caminho mais curto até %d: %s\n', n, mat2str(caminho_mais_curto));
    end
    
    % Exibir gráfico de tempo de execução
    figure;
    plot(tamanhos, resultados, '-o');
    xlabel('Tamanho do Grafo |V|');
    ylabel('Tempo de Execução (s)');
    title('Algoritmo de Bellman-Ford');
    grid on;
end

function M = gerar_grafo(n, densidade)
    l = rand(n) < densidade;  
    w = randi([1, 10], n, n) .* l;  
    M = cat(3, l, w);  % Retorna uma matriz com adjacências e pesos
end

function caminho = caminhoMaisCurto(M, Origem, Destino, n)
      l = M(:,:,1);  % A matriz de adjacências
    w = M(:,:,2);  % A matriz de pesos
    d = inf(1, n);
    p = zeros(1, n);
    d(Origem) = 0;

    % Algoritmo de Bellman-Ford
    for k = 1:n-1
        for u = 1:n
            for v = 1:n
                if l(u, v) == 1
                    if min([d(v), d(u) + w(u, v)]) == d(u) + w(u, v)
                        d(v) = d(u) + w(u, v);
                        p(v) = u;
                    end
                end
            end
        end
    end

    % Verificação de ciclo negativo
    nciclo = 0;
    for u = 1:n
        for v = 1:n
            if l(u, v) == 1
                if d(v) > d(u) + w(u, v)
                    nciclo = 1;
                    disp('Ciclo negativo detectado! Caminho mais curto não pode ser calculado.');
                    break;
                end
            end
        end
        if nciclo == 1
            break;
        end
    end

    if nciclo == 0
        disp('Caminho mais curto calculado com sucesso.');
    end
    % Se não houver ciclo negativo, calcular o caminho
    if nciclo
        caminho = [];  % Retorna um caminho vazio em caso de ciclo negativo
    else
        caminho = [];
        atual = Destino;
        while atual ~= 0
            caminho = [atual, caminho];
            atual = p(atual); 
        end
    end
end
