function show_puzzle(tiles)
% SHOW_PUZZLE Reconstructs and displays the image from a tiles cell array.
%
%   tiles: cell array {row, col} where each element is an image tile

    [gridRows, gridCols] = size(tiles);

    % Get tile size from the first tile
    [tileH, tileW, C] = size(tiles{1,1});

    % Create empty canvas for reconstructed image
    H = gridRows * tileH;
    W = gridCols * tileW;
    fullImg = zeros(H, W, C);

    % Stitch tiles back together
    for r = 1:gridRows
        for c = 1:gridCols
            rowStart = (r-1) * tileH + 1;
            rowEnd   = r * tileH;
            colStart = (c-1) * tileW + 1;
            colEnd   = c * tileW;

            fullImg(rowStart:rowEnd, colStart:colEnd, :) = tiles{r, c};
        end
    end

    % Display reconstructed image
    imshow(fullImg);
end
