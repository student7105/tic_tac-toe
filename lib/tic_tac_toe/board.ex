defmodule TicTacToe.Board do
  defstruct cells: %{}, size: 5

  def new do
    %__MODULE__{
      cells: Map.new(),
      size: 5
    }
  end

  def place_mark(board, {row, col}, mark) when row >= 0 and row < 5 and col >= 0 and col < 5 do
    if get_mark(board, {row, col}) == nil do
      %{board | cells: Map.put(board.cells, {row, col}, mark)}
    else
      {:error, :cell_occupied}
    end
  end

  def get_mark(board, {row, col}) do
    Map.get(board.cells, {row, col})
  end

  def full?(board) do
    positions = for row <- 0..4, col <- 0..4, do: {row, col}
    Enum.all?(positions, fn pos -> get_mark(board, pos) != nil end)
  end

  def to_list(board) do
    for row <- 0..4 do
      for col <- 0..4 do
        get_mark(board, {row, col})
      end
    end
  end
end
