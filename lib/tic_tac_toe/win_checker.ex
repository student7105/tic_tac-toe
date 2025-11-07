defmodule TicTacToe.WinChecker do
  def check_winner(board) do
    cond do
      winner = check_rows(board) -> winner
      winner = check_columns(board) -> winner
      winner = check_diagonals(board) -> winner
      TicTacToe.Board.full?(board) -> :draw
      true -> nil
    end
  end

  defp check_rows(board) do
    board_list = TicTacToe.Board.to_list(board)
    Enum.reduce_while(0..4, nil, fn row, _acc ->
      case check_line(Enum.at(board_list, row)) do
        nil -> {:cont, nil}
        winner -> {:halt, winner}
      end
    end)
  end

  defp check_columns(board) do
    board_list = TicTacToe.Board.to_list(board)
    Enum.reduce_while(0..4, nil, fn col, _acc ->
      column = Enum.map(board_list, &Enum.at(&1, col))
      case check_line(column) do
        nil -> {:cont, nil}
        winner -> {:halt, winner}
      end
    end)
  end

  defp check_diagonals(board) do
    board_list = TicTacToe.Board.to_list(board)
    diagonals = [
      # Главные диагонали
      for(i <- 0..4, do: Enum.at(Enum.at(board_list, i), i)),
      for(i <- 0..4, do: Enum.at(Enum.at(board_list, i), 4 - i)),
      # Дополнительные диагонали (сдвинутые на 1)
      for(i <- 0..3, do: Enum.at(Enum.at(board_list, i), i + 1)),
      for(i <- 0..3, do: Enum.at(Enum.at(board_list, i + 1), i)),
      for(i <- 0..3, do: Enum.at(Enum.at(board_list, i), 3 - i)),
      for(i <- 0..3, do: Enum.at(Enum.at(board_list, i + 1), 4 - i))
    ]

    Enum.reduce_while(diagonals, nil, fn diagonal, _acc ->
      case check_line(diagonal) do
        nil -> {:cont, nil}
        winner -> {:halt, winner}
      end
    end)
  end

  defp check_line(line) do
    line
    |> Enum.chunk_every(4, 1)
    |> Enum.find_value(fn chunk ->
      if length(chunk) == 4 and Enum.all?(chunk, & &1 == List.first(chunk)) and List.first(chunk) != nil do
        List.first(chunk)
      end
    end)
  end
end
