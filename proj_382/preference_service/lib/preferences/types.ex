defmodule PreferencesService.Types do
  @type preference_map :: %{
    notifications: %{
      on_comment: boolean,
      on_reply: boolean,
      on_upvote: boolean
    },
    display: %{
      theme: :dark | :light,
      font_size: :small | :medium | :large
    },
    sorting: :by_rating | :by_newest,
    language: String.t()
  }

  @spec default_preferences() :: preference_map()
  def default_preferences do
  %{
    notifications: %{
      on_comment: true,
      on_reply: true,
      on_upvote: false
    },
    display: %{
      theme: :dark,
      font_size: :medium
    },
    sorting: :by_rating,
    language: "en"
  }
  end
end
