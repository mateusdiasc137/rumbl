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

  @doc """
  Layout das páginas de vídeo: barra lateral "Rumbl" à esquerda + conteúdo.

  O CSS é puro (sem Tailwind), definido em `video_styles/1`.
  """
  attr :flash, :map, required: true
  slot :inner_block, required: true

  def shell(assigns) do
    ~H"""
    <.video_styles />
    <div class="rumbl-page">
      <aside class="rumbl-sidebar">
        <.link navigate={~p"/"} class="rumbl-brand">Rumbl</.link>
        <nav class="rumbl-nav">
          <.link navigate={~p"/videos"} class="active">Vídeos</.link>
          <.link navigate={~p"/users"}>Usuários</.link>
        </nav>
      </aside>

      <main class="rumbl-content">
        <p :if={msg = Phoenix.Flash.get(@flash, :error)} class="rumbl-flash">{msg}</p>
        {render_slot(@inner_block)}
      </main>
    </div>
    """
  end

  defp video_styles(assigns) do
    ~H"""
    <style>
      body { margin: 0; background: #ffffff; color: #111827;
             font-family: system-ui, -apple-system, "Segoe UI", Roboto, Arial, sans-serif; }

      .rumbl-page { display: flex; min-height: 100vh; }

      .rumbl-sidebar { width: 200px; flex-shrink: 0; background: #1f2a37; color: #f9fafb;
                       padding: 24px 20px; box-sizing: border-box; }
      .rumbl-brand { display: block; color: #ffffff; font-size: 22px; font-weight: 700;
                     text-decoration: none; margin-bottom: 32px; }
      .rumbl-nav a { display: block; color: #cbd5e1; text-decoration: none; font-size: 14px;
                     padding: 8px 12px; border-radius: 6px; margin-bottom: 4px; }
      .rumbl-nav a:hover { background: rgba(255, 255, 255, 0.08); color: #ffffff; }
      .rumbl-nav a.active { background: rgba(255, 255, 255, 0.12); color: #ffffff; font-weight: 600; }

      .rumbl-content { flex: 1; padding: 40px 48px; max-width: 960px; box-sizing: border-box; }
      .rumbl-content h1 { font-size: 30px; margin: 0 0 24px; }

      .rumbl-table { width: 100%; border-collapse: collapse; font-size: 15px; }
      .rumbl-table th { text-align: left; font-weight: 600; padding: 10px 12px;
                        border-bottom: 2px solid #374151; }
      .rumbl-table td { padding: 12px; border-bottom: 1px solid #e5e7eb; }
      .rumbl-table tbody tr:hover { background: #f3f4f6; }

      .rumbl-content a.rumbl-link { color: #1d4ed8; text-decoration: underline; }
      .rumbl-content a.rumbl-link:hover { color: #1e3a8a; }
      .rumbl-back { display: inline-block; color: #6b7280; font-size: 14px;
                    text-decoration: none; margin-bottom: 12px; }
      .rumbl-back:hover { color: #111827; }

      .rumbl-details { font-size: 15px; line-height: 1.5; margin-bottom: 24px; }
      .rumbl-details p { margin: 0 0 6px; }

      .rumbl-player { position: relative; width: 100%; aspect-ratio: 16 / 9; background: #d1d5db;
                      border-radius: 8px; overflow: hidden; }
      .rumbl-player iframe { position: absolute; inset: 0; width: 100%; height: 100%; border: 0; }
      .rumbl-player p { display: flex; height: 100%; margin: 0; align-items: center;
                        justify-content: center; color: #4b5563; }

      .rumbl-flash { background: #fee2e2; color: #991b1b; padding: 10px 14px;
                     border-radius: 6px; margin: 0 0 20px; }
    </style>
    """
  end
end
