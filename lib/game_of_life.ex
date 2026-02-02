defmodule GameOfLife do

  def neighbours({x, y}) do
    for dx <- -1..1,
        dy <- -1..1,
        not (dx == 0 and dy == 0),
    do: {x + dx, y + dy} 
  end

  def live_neighbours(cell, live_cells) do 
    cell 
    |> neighbours()
    |> Enum.count(&MapSet.member?(live_cells, &1))
  end

  def candidates(live_cells)do
    live_cells
    |> Enum.flat_map(&neighbours/1)
    |> Enum.concat(live_cells)
    |> MapSet.new()
  end

  def step(live_cells) do
    live_cells
    |> candidates()
    |> Enum.filter(fn cell ->
      n = live_neighbours(cell, live_cells)

      case MapSet.member?(live_cells, cell) do 
        true -> n == 2 or n == 3
        false -> n == 3
      end
    end)
    |> MapSet.new()
  end

  def render(live_cells, size \\ 20) do
    for y <- 0..size do 
      for x <- 0..size do
        if MapSet.member?(live_cells, {x, y}), do: "⬛", else: "⬜" 
      end
      |> Enum.join()
    end
    |> Enum.join("\n")
    |> IO.puts()
  end

  def run(live_cells, generation \\ 0) do
    IO.puts("Generation #{generation}")
    render(live_cells)

    Process.sleep(500)

    run(step(live_cells), generation + 1)
  end

end
