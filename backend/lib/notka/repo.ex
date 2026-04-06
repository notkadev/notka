defmodule Notka.Repo do
  use Ecto.Repo,
    otp_app: :notka,
    adapter: Ecto.Adapters.Postgres
end
