function [tiles, img] = load_and_split_image(imgPath, gridSize)
% LOAD_AND_SPLIT_IMAGE Loads an image, resizes it, and splits it into tiles.
%
%   [tiles, img] = load_and_split_image(imgPath, gridSize)
%   - imgPath:  path to the image file
%   - gridSize: number of tiles per row/column (e.g. 4 for 4x4)
%   - tiles:    cell array {row, col} with each tile as an image patch
%   - img:      resized full image used for tiling

    % Read image
    img = imread(imgPath);

    % Convert to double for later processing (or keep uint8 if you prefer)
    img = im2double(img);

    % Resize to a fixed square size that is divisible by gridSize
    % e.g. 400x400 or 512x512
    targetSize = 400;  % you can change to 512 if you want
    img = imresize(img, [targetSize targetSize]);

    % Compute tile size
    [H, W, C] = size(img);
    tileH = H / gridSize;
    tileW = W / gridSize;

    % Preallocate cell array for tiles
    tiles = cell(gridSize, gridSize);

    % Split into tiles
    for r = 1:gridSize
        for c = 1:gridSize
            rowStart = floor((r-1) * tileH) + 1;
            rowEnd   = floor(r * tileH);
            colStart = floor((c-1) * tileW) + 1;
            colEnd   = floor(c * tileW);

            tiles{r, c} = img(rowStart:rowEnd, colStart:colEnd, :);
        end
    end
end
