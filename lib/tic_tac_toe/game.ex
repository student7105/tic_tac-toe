defmodule TicTacToe.Game do
  defstruct [:board, :current_player, :status, :winner]

  def new do
    %__MODULE__{
      board: TicTacToe.Board.new(),
      current_player: "X",
      status: :playing,
      winner: nil
    }
  end

  def make_move(game, {row, col} = position) do
    case TicTacToe.Board.place_mark(game.board, position, game.current_player) do
      {:error, _reason} = error -> error
      new_board ->
        game = %{game | board: new_board}
        check_game_state(game)
    end
  end

  defp check_game_state(game) do
    case TicTacToe.WinChecker.check_winner(game.board) do
      nil ->
        %{game |
          current_player: next_player(game.current_player),
          status: :playing
        }
      :draw ->
        %{game |
          status: :game_over,
          winner: nil
        }
      winner ->
        %{game |
          status: :game_over,
          winner: winner
        }
    end
  end

  defp next_player("X"), do: "O"
  defp next_player("O"), do: "X"
end
