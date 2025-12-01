function val = border_mismatch_score(tile, tiles, side)
% Computes how well this tile matches others on a given side.
% Lower value = matches well (bad for border)
% Higher value = mismatches (good for border)

    N = numel(tiles);
    opposite = struct('top','bottom','bottom','top','left','right','right','left');
    sideB = opposite.(side);

    bestMatch = Inf;

    for j = 1:N
        if isequal(tile, tiles{j}), continue; end
        d = edge_distance(tile, side, tiles{j}, sideB);
        if d < bestMatch
            bestMatch = d;
        end
    end

    val = bestMatch;
end
