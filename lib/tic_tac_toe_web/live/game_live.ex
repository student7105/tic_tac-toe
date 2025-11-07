defmodule TicTacToeWeb.GameLive do
  use TicTacToeWeb, :live_view

  def mount(_params, _session, socket) do
    {:ok, assign(socket, game: TicTacToe.Game.new())}
  end

  def handle_event("make_move", %{"row" => row, "col" => col}, socket) do
    case TicTacToe.Game.make_move(socket.assigns.game, {String.to_integer(row), String.to_integer(col)}) do
      {:error, _reason} -> {:noreply, socket}
      new_game -> {:noreply, assign(socket, game: new_game)}
    end
  end

  def handle_event("new_game", _params, socket) do
    {:noreply, assign(socket, game: TicTacToe.Game.new())}
  end

  def render(assigns) do
    ~H"""
    <div class="game-container">
      <h1 class="text-2xl font-bold mb-4">Tic Tac Toe</h1>

      <div class="game-status mb-4">
        <%= if @game.status == :playing do %>
          <p class="text-lg">Current player: <span class="font-bold"><%= @game.current_player %></span></p>
        <% else %>
          <p class="text-lg">
            <%= if @game.winner do %>
              Player <span class="font-bold"><%= @game.winner %></span> wins!
            <% else %>
              It's a draw!
            <% end %>
          </p>
        <% end %>
      </div>

      <div class="game-board">
        <%= for {row, row_index} <- Enum.with_index(TicTacToe.Board.to_list(@game.board)) do %>
          <div class="board-row">
            <%= for {mark, col_index} <- Enum.with_index(row) do %>
              <button
                  class={"cell#{if mark, do: " marked", else: ""}"}
                  data-mark={mark}
                phx-click="make_move"
                phx-value-row={row_index}
                phx-value-col={col_index}
                disabled={@game.status != :playing}
              >
                <%= mark || "" %>
              </button>
            <% end %>
          </div>
        <% end %>
      </div>

      <button
        class="new-game-button mt-4"
        phx-click="new_game"
      >
        New Game
      </button>
    </div>
    """
  end
end
