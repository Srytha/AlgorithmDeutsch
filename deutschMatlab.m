function deutsch(function_case)

    % Algoritmo de Deutsch
    % Caso 1: f(0)=0, f(1)=0 constante
    % Caso 2: f(0)=1, f(1)=1 constante
    % Caso 3: f(0)=0, f(1)=1 balanceada
    % Caso 4: f(0)=1, f(1)=0 balanceada


    ket0 = [1; 0];
    ket1 = [0; 1];

    % Puertas cuanticas 
    H = (1/sqrt(2))*[1  1;
                     1 -1];
    X = [0 1;
         1 0];

    CNOT = [1 0 0 0;
            0 1 0 0;
            0 0 0 1;
            0 0 1 0];


    % Estado |0>|1> 
    state = kron(ket0, ket1);

    % Hadamard 
    state = kron(H, H) * state;

    % oraculo
    switch function_case
        case 1
            oracleUf = eye(4); %f(x)=0

        case 2
            oracleUf = kron(eye(2), X); %f(x)=1

        case 3
            oracleUf = CNOT; %f(x) = x 

        case 4
            oracleUf = kron(eye(2), X) * CNOT;  % f(x) = ¬x

        otherwise
            error('function_case debe ser 1, 2, 3 o 4');
    end

 
    state = oracleUf * state;

    % Hadamar otra vez
    state = kron(H, eye(2)) * state;

    % --- Probabilidades ---
    probZero = abs(state(1))^2 + abs(state(2))^2;
    probOne  = abs(state(3))^2 + abs(state(4))^2;

    fprintf("\nResultados:\n");
    fprintf("Probabilidad de medir 0: %.3f\n", probZero);
    fprintf("Probabilidad de medir 1: %.3f\n", probOne);

    if probOne > probZero
        disp("La función f(x) es BALANCEADA.");
    else
        disp("La función f(x) es CONSTANTE.");
    end
end
