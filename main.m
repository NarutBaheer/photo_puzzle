clc; clear; close all;

imgPath  = 'test_image.jpg';
gridSize = 4;

% 1. Load and split image
[tiles, originalImg] = load_and_split_image(imgPath, gridSize);

figure;
imshow(originalImg);
title('Original Image');

% 2. Shuffle tiles
[shuffledTiles, perm] = shuffle_tiles(tiles);

% 3. Show shuffled puzzle
figure;
show_puzzle(shuffledTiles);
title('Shuffled Puzzle');

% 3. Solve puzzle (attempt to reconstruct original)
predictedOrder = unshuffle_tiles(shuffledTiles);

% Display reconstructed puzzle
reconstructedTiles = cell(size(shuffledTiles));
for r = 1:gridSize
    for c = 1:gridSize
        idx = predictedOrder(r,c);
        reconstructedTiles{r,c} = shuffledTiles{idx};
    end
end

figure;
show_puzzle(reconstructedTiles);
title('Reconstructed Puzzle (Predicted Order)');

% Compare with ground truth (shuffled perm)
trueOrder = reshape(perm, [gridSize, gridSize]);
correct = (trueOrder == predictedOrder);
accuracy = sum(correct(:)) / numel(correct) * 100;

disp("Reconstruction accuracy (% correct positions):");
disp(accuracy);


% For testing
disp("Permutation used to shuffle:");
disp(perm);






% Test edge distance between tile 1 and tile 2 horizontally
testDist = edge_distance(tiles{1,1}, 'right', tiles{1,2}, 'left');
disp("Edge distance between tile(1,1) right and tile(1,2) left:");
disp(testDist);
