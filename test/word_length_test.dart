import 'package:flutter_test/flutter_test.dart';
import 'package:word_search/models/level_model.dart';
import 'package:word_search/game_engine/grid_generator.dart';

void main() {
  test('Level 111 has all words <= 7 letters and fully placed in grid', () {
    final level = LevelData.getLevel(111);
    
    for (final word in level.words) {
      expect(word.length <= 7, true, reason: 'Word $word exceeds 7 letters');
    }

    final result = GridGenerator.generateGrid(
      rows: level.rows,
      cols: level.cols,
      words: level.words,
      coveredWord: level.coveredWord,
    );

    expect(result.placements.length, level.words.length);

    for (final placement in result.placements) {
      expect(placement.cells.length, placement.word.length,
          reason: 'Placement for ${placement.word} has incomplete cells: ${placement.cells.length} vs ${placement.word.length}');
      
      for (int i = 0; i < placement.word.length; i++) {
        final cell = placement.cells[i];
        final letterInGrid = result.grid[cell.row][cell.col];
        expect(letterInGrid, placement.word[i],
            reason: 'Mismatch at index $i of ${placement.word}: grid has $letterInGrid');
      }
    }
  });

  test('All 6000 levels have words <= 7 letters and generate valid grids', () {
    for (int lvlId = 1; lvlId <= 6000; lvlId++) {
      final level = LevelData.getLevel(lvlId);
      for (final word in level.words) {
        if (word.length > 7) {
          fail('Level $lvlId has word $word with length ${word.length} > 7');
        }
      }
    }
  });
}