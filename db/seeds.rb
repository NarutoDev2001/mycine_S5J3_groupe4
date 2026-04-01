require 'faker'

Movie.destroy_all   # supprime les anciens films

genres = ["action", "horreur", "comédie", "drame"]

100.times do
  Movie.create(
    name: Faker::Movie.title,                  # titre plausible
    year: rand(1900..2020),                    # année aléatoire
    genre: genres.sample,                      # genre choisi
    synopsis: Faker::Lorem.sentence(word_count: 10), # synopsis de 10 mots
    director: Faker::Name.name,                # nom plausible
    mycine_rating: rand(0.0..5.0).round(1),    # note entre 0 et 5 avec décimale
    my_rating: nil,                            # pas encore noté
    already_seen: false                        # pas encore vu
  )
end
