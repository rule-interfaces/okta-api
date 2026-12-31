import Coder_Macros
public import JSON
public import JSON_Macros

extension Okta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFactorSecurityQuestionProfile: Hashable, Sendable, JSON.Coded {
        public var answer: String?
        public var question: Okta.UserFactorSecurityQuestionProfile.Question?
        @Named("questionText")
        public var questionText: String?

        public init(answer: String? = nil, question: Okta.UserFactorSecurityQuestionProfile.Question? = nil, questionText: String? = nil) {
            self.answer = answer
            self.question = question
            self.questionText = questionText
        }
    }
}

extension Okta.UserFactorSecurityQuestionProfile.Question {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disliked_food": .dislikedFood
            case "name_of_first_plush_toy": .nameOfFirstPlushToy
            case "first_award": .firstAward
            case "favorite_security_question": .favoriteSecurityQuestion
            case "favorite_toy": .favoriteToy
            case "first_computer_game": .firstComputerGame
            case "favorite_movie_quote": .favoriteMovieQuote
            case "first_sports_team_mascot": .firstSportsTeamMascot
            case "first_music_purchase": .firstMusicPurchase
            case "favorite_art_piece": .favoriteArtPiece
            case "grandmother_favorite_desert": .grandmotherFavoriteDesert
            case "first_thing_cooked": .firstThingCooked
            case "childhood_dream_job": .childhoodDreamJob
            case "first_kiss_location": .firstKissLocation
            case "place_where_significant_other_was_met": .placeWhereSignificantOtherWasMet
            case "favorite_vacation_location": .favoriteVacationLocation
            case "new_years_two_thousand": .newYearsTwoThousand
            case "favorite_speaker_actor": .favoriteSpeakerActor
            case "favorite_book_movie_character": .favoriteBookMovieCharacter
            case "favorite_sports_player": .favoriteSportsPlayer
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dislikedFood: "disliked_food"
        case .nameOfFirstPlushToy: "name_of_first_plush_toy"
        case .firstAward: "first_award"
        case .favoriteSecurityQuestion: "favorite_security_question"
        case .favoriteToy: "favorite_toy"
        case .firstComputerGame: "first_computer_game"
        case .favoriteMovieQuote: "favorite_movie_quote"
        case .firstSportsTeamMascot: "first_sports_team_mascot"
        case .firstMusicPurchase: "first_music_purchase"
        case .favoriteArtPiece: "favorite_art_piece"
        case .grandmotherFavoriteDesert: "grandmother_favorite_desert"
        case .firstThingCooked: "first_thing_cooked"
        case .childhoodDreamJob: "childhood_dream_job"
        case .firstKissLocation: "first_kiss_location"
        case .placeWhereSignificantOtherWasMet: "place_where_significant_other_was_met"
        case .favoriteVacationLocation: "favorite_vacation_location"
        case .newYearsTwoThousand: "new_years_two_thousand"
        case .favoriteSpeakerActor: "favorite_speaker_actor"
        case .favoriteBookMovieCharacter: "favorite_book_movie_character"
        case .favoriteSportsPlayer: "favorite_sports_player"
        case .other(let value): value
        }
    }
}

extension Okta.UserFactorSecurityQuestionProfile {
    public enum Question: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dislikedFood
        case nameOfFirstPlushToy
        case firstAward
        case favoriteSecurityQuestion
        case favoriteToy
        case firstComputerGame
        case favoriteMovieQuote
        case firstSportsTeamMascot
        case firstMusicPurchase
        case favoriteArtPiece
        case grandmotherFavoriteDesert
        case firstThingCooked
        case childhoodDreamJob
        case firstKissLocation
        case placeWhereSignificantOtherWasMet
        case favoriteVacationLocation
        case newYearsTwoThousand
        case favoriteSpeakerActor
        case favoriteBookMovieCharacter
        case favoriteSportsPlayer
        case other(String)
    }
}
