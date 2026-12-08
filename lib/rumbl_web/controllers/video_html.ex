defmodule RumblWeb.VideoHTML do
  use RumblWeb, :html

  embed_templates "video_html/*"

  @doc """
  Converte um link do YouTube (watch?v=, youtu.be/, shorts/ ou embed/)
  no endereço de embed usado pelo <iframe>. Retorna nil se não for do YouTube.
  """
  def youtube_embed_url(url) when is_binary(url) do
    regex = ~r"(?:youtube\.com/(?:watch\?(?:.*&)?v=|embed/|shorts/|live/)|youtu\.be/)([\w-]{11})"

    case Regex.run(regex, url) do
      [_, id] -> "https://www.youtube.com/embed/#{id}"
      nil -> nil
    end
  end

  def youtube_embed_url(_url), do: nil
end
