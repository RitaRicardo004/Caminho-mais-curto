
% Gera instancias para um problema do caminho mais curto
%      -com grafos incompletos
%      -n vértices
%  
%   
% 
% o ficheiro é gerado no formato *.MAT e é compativel com o
% LerDados.m


% Começa por transmitir ao utilizador informações acerca do que lhe vai ser pedido

disp('Este procedimento gera instancias para o problema do caminho mais curto.');
prompt = 'Quantas instancias pretende gerar? ';


%if ~isinteger(promt)
    %fprintf('Atencao: o número de instancias a gerar deve ser um inteiro positivo.') 
    %return 
%end
    numFicheiros = input(prompt);


for f=1:numFicheiros
    fprintf('A gerar a instancia %i.\n', f);
    prompt = 'Introduza o número total de vertices? ';
    n = input(prompt);
    
   
    
    fnameo=['Inst', int2str(f),'.MAT'];
      
   
   % Gerar Matriz de adjacência
   adj=ones(n,n);
   adj(1:n+1:end) = 0; % força a que a diagonal principal seja zero
   % forçar a que o grafo não seja completo, considerando um target para a densidade de 75%
   nZeros= round(0.25*n^2); % o número de zeros deve ser inteiro
   for z =1:nZeros
	    i= randi([1,n]);% gera a linha
        j= randi([1,n]);% gera a coluna. Pode suceder que j=i. Nesse caso a densidade do grafo gerado é inferior a 75% 
	adj(i,j)=0; 
   end
   
% Gerar Custos:      
   for i =1:n
      for j=1:n
	    if adj(i,j)==1
	       c(i,j)=randi([1,25]); % O limite superior pode ser ajustado conforme o tipo de problema
	    else
       	   c(i,j)=Inf; % se não há arco, o custo será infifito
	    end  
      end
   end
  
      Dados=vertcat(adj,c);
      save(fnameo, 'Dados');

end
