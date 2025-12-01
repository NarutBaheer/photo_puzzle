function startTile = find_best_start_tile(tiles)
% Finds tile most likely to be a corner by mismatch score

    N = numel(tiles);
    sides = ["top", "bottom", "left", "right"];
    opposite = ["bottom", "top", "right", "left"];

    scores = zeros(N,1);

    % For each tile
    for i = 1:N
        bestMatches = zeros(4,1);

        % For each side
        for s = 1:4
            sideA = sides(s);
            sideB = opposite(s);

            minScore = Inf;

            % Compare with all other tiles
            for j = 1:N
                if i == j, continue; end
                d = edge_distance(tiles{i}, sideA, tiles{j}, sideB);
                if d < minScore
                    minScore = d;
                end
            end

            bestMatches(s) = minScore;
        end

        % Total mismatch score (higher = more like a corner)
        scores(i) = sum(bestMatches);
    end

    % Start tile = tile with highest total mismatch
    [~, startTile] = max(scores);
end
