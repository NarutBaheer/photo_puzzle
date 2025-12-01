function dist = tile_color_distance(tileA, tileB)
% TILE_COLOR_DISTANCE Computes distance based on average RGB color.

    meanA = squeeze(mean(mean(tileA,1),2)); % 3x1 vector
    meanB = squeeze(mean(mean(tileB,1),2)); % 3x1 vector

    dist = sum((meanA - meanB).^2);  % squared Euclidean distance
end
