%-----------------------------------------------------------------------------
%% Heuristica:
%-----------------------------------------------------------------------------
n = size(M,2); % Obtém o número de nós
l = M(1:n, :); % Matriz de adjacência (ligações entre os nós)
w = M(n+1:end, :); % Matriz de pesos (custos das arestas)

% Solicita ao usuário os nós de origem e destino
Origem = input(sprintf('Indique qual o nó de Origem (1, %d): ', n));
Destino = input(sprintf('Indique qual o nó de Destino (1, %d): ', n));

d = inf(1, n); % Inicializa as distâncias como infinito
p = zeros(1, n);  % Inicializa os predecessores como zero

d(Origem) = 0; % Distância do nó de origem 
 
nciclo=0; % Variável para verificar se há ciclo negativo

%% inicio da heuristica - Bellman-Ford
for k = 1:n-1 % Faz n-1 iterações
    for u = 1:n % Percorre os nós de origem
        for v = 1:n % Percorre os nós de destino
            if l(u, v) == 1 % Se existe uma aresta entre u e v
                if min([d(v), d(u) + w(u ,v)]) == d(u) + w(u ,v) % Se a distância através de u for menor
                    d(v) = d(u) + w(u ,v);  % Atualiza a distância de v
                    p(v) = u;  % Atualiza o predecessor de v
                end
            end
        end
    end
end


%% Ciclo Negativo - Verifica se existe um ciclo negativo
for u = 1:n  % Verifica se é possível melhorar a distância
    for v = 1:n
        if l(u, v) == 1 % Se existe uma aresta
            if d(v) > d(u) + w(u, v) % Se ainda for possível melhorar a distância
                nciclo = 1; % Ciclo negativo detectado
                disp('Ciclo negativo detectado! Caminho mais curto não pode ser calculado.');
                break; % Interrompe o segundo loop for
            end
        end
    end
    if nciclo == 1 % Se ciclo negativo foi detectado, interrompe o primeiro loop
        break; % Interrompe o loop principal
    end
end

% Se não houver ciclo negativo, exibe o caminho mais curto
if nciclo == 0
    disp('Caminho mais curto calculado com sucesso.');

    % Exibe o caminho
    caminho = []; % Inicializa o vetor para o caminho
    atual = Destino;  % Começa a reconstruir o caminho a partir do destino

    while atual ~= 0  % Enquanto não chegar no nó de origem
        caminho = [atual, caminho];  % Adiciona o nó atual ao caminho
        atual = p(atual);  % Vai para o predecessor
    end

    %Exibe os resultados no ecrã
    disp('Caminho mais curto : ');
    disp(['[', sprintf('%d ', caminho), ']']); % Exibe o caminho
    disp('A distância total do caminho é: ');
    disp(d(Destino));  % Exibe a distância total
end