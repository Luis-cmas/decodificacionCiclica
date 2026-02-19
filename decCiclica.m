% Haga un programa para dividir dos polinomios en GF(p) y úselo para decodificar una palabra de código cíclico recibida con error.
% Notas:
% es necesario caracterizar el código generando su tabla de síndromes a partir del polinomio generador g(x) y el orden del campo p.
% encapsule su código para decodificar de manera que lo pueda usar posteriormente en otro programa más grande.
function y = decCiclica(r, g, campo)

    polir = gf(r, campo);
    g = gf(g, campo);
    
    % Cálculo del síndrome
    [~, sindrome] = gfdeconv(polir, g);
    
    % Verificación de errores
    if isempty(sindrome)
        disp('No se detectaron errores');
        y = r(1:end - numel(g) + 1);
    else
        % Cálculo del error
        [~, errores] = gffactor(sindrome);
        
        % Cálculo de la posicion del error
        posicion = find(errores ~= 0);
        
        % Corrección de errores
        correccion = r;
        correccion(posicion) = campo.add(correccion(posicion), 1);
        
        disp('Se detectaron errores');
        y = correccion(1:end - numel(g) + 1);
    end
end
