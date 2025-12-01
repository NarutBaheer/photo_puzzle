function predictedOrder = unshuffle_tiles(shuffledTiles)
% UNSHUFFLE_TILES Reconstructs tile order using multi-start greedy matching.
%
% Output:
%   predictedOrder (R x C) matrix of tile indices into shuffledTiles

    alpha = 0.8;  % weight for edge matching (1 - alpha = color weight)

    [R, C] = size(shuffledTiles);
    N = R * C;

    % Flatten tiles into 1D cell array for easier indexing
    tiles = reshape(shuffledTiles, [N, 1]);

    bestGlobalCost = Inf;
    bestOrder = [];

    % Try every tile as a possible starting tile
    for startTile = 1:N
        order = greedy_from_start(tiles, R, C, startTile, alpha);
        cost  = puzzle_cost(order, tiles, alpha);

        if cost < bestGlobalCost
            bestGlobalCost = cost;
            bestOrder = order;
        end
    end

    predictedOrder = bestOrder;
end


% ====== Helper: one greedy run from a given starting tile ======
function order = greedy_from_start(tiles, R, C, startTile, alpha)
    N = numel(tiles);

    used = false(N,1);
    order = zeros(R, C);

    % place starting tile at (1,1)
    order(1,1) = startTile;
    used(startTile) = true;

    % fill row by row
    for r = 1:R
        for c = 1:C

            % skip the starting tile
            if r == 1 && c == 1
                continue
            end

            bestTile  = -1;
            bestScore = Inf;

            for candidate = 1:N
                if used(candidate)
                    continue
                end

                score = 0;

                % match left neighbor if exists
                if c > 1
                    leftTile = order(r, c-1);
                    edgeScore  = edge_distance(tiles{leftTile}, 'right', tiles{candidate}, 'left');
                    colorScore = tile_color_distance(tiles{candidate}, tiles{leftTile});
                    score = score + alpha * edgeScore + (1 - alpha) * colorScore;
                end

                % match top neighbor if exists
                if r > 1
                    topTile = order(r-1, c);
                    edgeScore  = edge_distance(tiles{topTile}, 'bottom', tiles{candidate}, 'top');
                    colorScore = tile_color_distance(tiles{candidate}, tiles{topTile});
                    score = score + alpha * edgeScore + (1 - alpha) * colorScore;
                end

                if score < bestScore
                    bestScore = score;
                    bestTile  = candidate;
                end
            end

            order(r,c) = bestTile;
            used(bestTile) = true;
        end
    end
end


% ====== Helper: global cost of a completed puzzle ======
function cost = puzzle_cost(order, tiles, alpha)
    [R, C] = size(order);
    cost = 0;

    for r = 1:R
        for c = 1:C
            idx = order(r,c);

            % right neighbor
            if c < C
                idxR = order(r, c+1);
                edgeScore  = edge_distance(tiles{idx}, 'right', tiles{idxR}, 'left');
                colorScore = tile_color_distance(tiles{idx}, tiles{idxR});
                cost = cost + alpha * edgeScore + (1 - alpha) * colorScore;
            end

            % bottom neighbor
            if r < R
                idxB = order(r+1, c);
                edgeScore  = edge_distance(tiles{idx}, 'bottom', tiles{idxB}, 'top');
                colorScore = tile_color_distance(tiles{idx}, tiles{idxB});
                cost = cost + alpha * edgeScore + (1 - alpha) * colorScore;
            end
        end
    end
end
