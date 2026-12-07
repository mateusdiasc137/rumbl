defmodule Rumbl.Multimedia do
  @moduledoc """
  The Multimedia context.
  """

  alias Rumbl.Multimedia.Video

  # Para trocar um vídeo, basta colar o link do YouTube em `url`.
  # Qualquer formato serve: youtube.com/watch?v=..., youtu.be/..., shorts/...
  def list_videos do
    [
      %Video{
        id: "1",
        title: "Me at the zoo",
        url: "https://www.youtube.com/watch?v=jNQXAC9IVRw"
      },
      %Video{
        id: "2",
        title: "HINO DO VASCO DA GAMA",
        url: "https://youtu.be/RS4ZzYjFZcE?si=GJOnoLYnhVkJ1QV9"
      },
      %Video{
        id: "3",
        title: "System Of A Down - Lost In Hollywood",
        url: "https://youtu.be/mna8mZP9eSg?si=5XhNVi5VWUuiLqfz"
      }
    ]
  end

  def get_video(id) do
    Enum.find(list_videos(), fn video -> video.id == id end)
  end
end
