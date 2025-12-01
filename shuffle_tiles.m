function [shuffledTiles, perm] = shuffle_tiles(tiles)
% SHUFFLE_TILES Randomly permutes the tiles and returns
% the shuffled tile grid + the permutation vector.

    [R, C] = size(tiles);
    N = R * C;

    % Flatten tiles into a 1D cell array
    flatTiles = reshape(tiles, [N, 1]);

    % Generate random permutation
    perm = randperm(N);

    % Apply permutation
    shuffledFlat = flatTiles(perm);

    % Reshape back to R x C
    shuffledTiles = reshape(shuffledFlat, [R, C]);
end
