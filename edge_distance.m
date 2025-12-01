function dist = edge_distance(tileA, sideA, tileB, sideB)
% EDGE_DISTANCE Computes MSE distance between a specific edge of two tiles.
%
% sides: 'top', 'bottom', 'left', 'right'

    % Extract edges
    edgeA = get_edge(tileA, sideA);
    edgeB = get_edge(tileB, sideB);

    % Convert to double if needed
    edgeA = double(edgeA);
    edgeB = double(edgeB);

    % Mean Squared Error (MSE)
    diff = edgeA - edgeB;
    dist = mean(diff(:).^2);
end


function edge = get_edge(tile, side)
    switch side
        case 'top'
            edge = tile(1, :, :);
        case 'bottom'
            edge = tile(end, :, :);
        case 'left'
            edge = tile(:, 1, :);
        case 'right'
            edge = tile(:, end, :);
        otherwise
            error('Invalid side');
    end
end
