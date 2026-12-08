defmodule RumblWeb.Layouts do
  @moduledoc """
  This module holds layouts and related functionality
  used by your application.
  """
  use RumblWeb, :html

  # Embed all files in layouts/* within this module.
  # The default root.html.heex file contains the HTML
  # skeleton of your application, namely HTML headers
  # and other static content.
  embed_templates "layouts/*"

  @doc """
  Renders your app layout.

  This function is typically invoked from every template,
  and it often contains your application menu, sidebar,
  or similar.

  ## Examples

      <Layouts.app flash={@flash}>
        <h1>Content</h1>
      </Layouts.app>

  """
  attr :flash, :map, required: true, doc: "the map of flash messages"

  attr :current_scope, :map,
    default: nil,
    doc: "the current [scope](https://phoenix.hexdocs.pm/scopes.html)"

  slot :inner_block, required: true

  def app(assigns) do
    ~H"""
    <header class="navbar px-4 sm:px-6 lg:px-8">
      <div class="flex-1">
        <a href="/" class="flex-1 flex w-fit items-center gap-2">
          <img src={~p"/images/logo.svg"} width="36" />
          <span class="text-sm font-semibold">v{Application.spec(:phoenix, :vsn)}</span>
        </a>
      </div>
      
      <div class="flex-none">
        <ul class="flex px-1 space-x-4 items-center">
          <li>
            <a href="https://phoenixframework.org/" class="btn btn-ghost">Website</a>
          </li>
          
          <li>
            <a href="https://github.com/phoenixframework/phoenix" class="btn btn-ghost">GitHub</a>
          </li>
          
          <li>
            <.theme_toggle />
          </li>
          
          <li>
            <a href="https://phoenix.hexdocs.pm/overview.html" class="btn btn-primary">
              Get Started <span aria-hidden="true">&rarr;</span>
            </a>
          </li>
        </ul>
      </div>
    </header>

    <main class="px-4 py-20 sm:px-6 lg:px-8">
      <div class="mx-auto max-w-2xl space-y-4">
        {render_slot(@inner_block)}
      </div>
    </main>
     <.flash_group flash={@flash} />
    """
  end

  @doc """
  Layout do Rumbl: barra lateral à esquerda + conteúdo.

  O CSS é puro (sem Tailwind), definido em `rumbl_styles/1`.

      <Layouts.rumbl flash={@flash} current_user={@current_user} active={:users}>
        <h1>Conteúdo</h1>
      </Layouts.rumbl>
  """
  attr :flash, :map, required: true
  attr :current_user, :any, default: nil
  attr :active, :atom, default: nil, values: [nil, :videos, :users, :login]
  slot :inner_block, required: true

  def rumbl(assigns) do
    ~H"""
    <.rumbl_styles />
    <div class="rumbl-page">
      <aside class="rumbl-sidebar">
        <.link navigate={~p"/"} class="rumbl-brand">Rumbl</.link>
        <nav class="rumbl-nav">
          <.link navigate={~p"/videos"} class={@active == :videos && "active"}>Vídeos</.link>
          <.link navigate={~p"/users"} class={@active == :users && "active"}>Usuários</.link>
        </nav>
        
        <div class="rumbl-session">
          <%= if @current_user do %>
            <p>Logado como <strong>{@current_user.username}</strong></p>
            
            <.link href={~p"/sessions/#{@current_user}"} method="delete" id="logout-link">
              Sair
            </.link>
          <% else %>
            <.link navigate={~p"/sessions/new"} class={@active == :login && "active"}>Entrar</.link>
            <.link navigate={~p"/users/new"}>Cadastrar</.link>
          <% end %>
        </div>
      </aside>
      
      <main class="rumbl-content">
        <p :if={msg = Phoenix.Flash.get(@flash, :info)} class="rumbl-flash info" id="flash-info">
          {msg}
        </p>
        
        <p :if={msg = Phoenix.Flash.get(@flash, :error)} class="rumbl-flash error" id="flash-error">
          {msg}
        </p>
         {render_slot(@inner_block)}
      </main>
    </div>
    """
  end

  defp rumbl_styles(assigns) do
    ~H"""
    <style>
      body { margin: 0; background: #ffffff; color: #111827;
             font-family: system-ui, -apple-system, "Segoe UI", Roboto, Arial, sans-serif; }

      .rumbl-page { display: flex; min-height: 100vh; }

      .rumbl-sidebar { width: 200px; flex-shrink: 0; background: #1f2a37; color: #f9fafb;
                       padding: 24px 20px; box-sizing: border-box;
                       display: flex; flex-direction: column; }
      .rumbl-brand { display: block; color: #ffffff; font-size: 22px; font-weight: 700;
                     text-decoration: none; margin-bottom: 32px; }
      .rumbl-nav a, .rumbl-session a { display: block; color: #cbd5e1; text-decoration: none;
                     font-size: 14px; padding: 8px 12px; border-radius: 6px; margin-bottom: 4px; }
      .rumbl-nav a:hover, .rumbl-session a:hover { background: rgba(255, 255, 255, 0.08); color: #ffffff; }
      .rumbl-nav a.active, .rumbl-session a.active { background: rgba(255, 255, 255, 0.12);
                     color: #ffffff; font-weight: 600; }
      .rumbl-session { margin-top: auto; padding-top: 16px;
                       border-top: 1px solid rgba(255, 255, 255, 0.12); }
      .rumbl-session p { font-size: 13px; color: #94a3b8; margin: 0 12px 8px; overflow-wrap: anywhere; }
      .rumbl-session p strong { color: #f9fafb; }

      .rumbl-content { flex: 1; padding: 40px 48px; max-width: 960px; box-sizing: border-box; }
      .rumbl-content h1 { font-size: 30px; margin: 0 0 24px; }

      .rumbl-table { width: 100%; border-collapse: collapse; font-size: 15px; }
      .rumbl-table th { text-align: left; font-weight: 600; padding: 10px 12px;
                        border-bottom: 2px solid #374151; }
      .rumbl-table td { padding: 12px; border-bottom: 1px solid #e5e7eb; }
      .rumbl-table tbody tr:hover { background: #f3f4f6; }
      .rumbl-actions a { margin-right: 14px; }

      .rumbl-content a.rumbl-link { color: #1d4ed8; text-decoration: underline; }
      .rumbl-content a.rumbl-link:hover { color: #1e3a8a; }
      .rumbl-content a.rumbl-link.danger { color: #b91c1c; }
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

      .rumbl-flash { padding: 10px 14px; border-radius: 6px; margin: 0 0 20px; }
      .rumbl-flash.info { background: #dcfce7; color: #166534; }
      .rumbl-flash.error { background: #fee2e2; color: #991b1b; }

      .rumbl-form { max-width: 380px; }
      .rumbl-form .fieldset { margin-bottom: 16px; }
      .rumbl-form .label { display: block; font-size: 14px; font-weight: 600; margin-bottom: 6px; }
      .rumbl-form input[type="text"], .rumbl-form input[type="password"] {
        width: 100%; box-sizing: border-box; padding: 9px 12px; font-size: 15px;
        border: 1px solid #d1d5db; border-radius: 6px; }
      .rumbl-form input:focus { outline: 2px solid #93c5fd; border-color: #3b82f6; }
      .rumbl-form .input-error { border-color: #dc2626; }
      .rumbl-form .text-error { color: #b91c1c; font-size: 13px; margin: 6px 0 0; }
      .rumbl-form button { background: #1f2a37; color: #ffffff; border: 0; border-radius: 6px;
                           padding: 10px 18px; font-size: 15px; cursor: pointer; }
      .rumbl-form button:hover { background: #374151; }
    </style>
    """
  end

  @doc """
  Shows the flash group with standard titles and content.

  ## Examples

      <.flash_group flash={@flash} />
  """
  attr :flash, :map, required: true, doc: "the map of flash messages"
  attr :id, :string, default: "flash-group", doc: "the optional id of flash container"

  def flash_group(assigns) do
    ~H"""
    <div id={@id} aria-live="polite">
      <.flash kind={:info} flash={@flash} /> <.flash kind={:error} flash={@flash} />
      <.flash
        id="client-error"
        kind={:error}
        title={gettext("We can't find the internet")}
        phx-disconnected={
          show(".phx-client-error #client-error")
          |> JS.remove_attribute("hidden", to: ".phx-client-error #client-error")
        }
        phx-connected={hide("#client-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
      
      <.flash
        id="server-error"
        kind={:error}
        title={gettext("Something went wrong!")}
        phx-disconnected={
          show(".phx-server-error #server-error")
          |> JS.remove_attribute("hidden", to: ".phx-server-error #server-error")
        }
        phx-connected={hide("#server-error") |> JS.set_attribute({"hidden", ""})}
        hidden
      >
        {gettext("Attempting to reconnect")}
        <.icon name="hero-arrow-path" class="ml-1 size-3 motion-safe:animate-spin" />
      </.flash>
    </div>
    """
  end

  @doc """
  Provides dark vs light theme toggle based on themes defined in app.css.

  See <head> in root.html.heex which applies the theme before page load.
  """
  def theme_toggle(assigns) do
    ~H"""
    <div class="card relative flex flex-row items-center border-2 border-base-300 bg-base-300 rounded-full">
      <div class="absolute w-1/3 h-full rounded-full border-1 border-base-200 bg-base-100 brightness-200 left-0 [[data-theme=light]_&]:left-1/3 [[data-theme=dark]_&]:left-2/3 [[data-theme-source=system]_&]:!left-0 transition-[left]" />
      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="system"
      >
        <.icon name="hero-computer-desktop-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>
      
      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="light"
      >
        <.icon name="hero-sun-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>
      
      <button
        class="flex p-2 cursor-pointer w-1/3"
        phx-click={JS.dispatch("phx:set-theme")}
        data-phx-theme="dark"
      >
        <.icon name="hero-moon-micro" class="size-4 opacity-75 hover:opacity-100" />
      </button>
    </div>
    """
  end
end
