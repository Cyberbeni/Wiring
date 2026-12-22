enum CoverControl: Decodable {
	case homeAssistantRemote(HomeAssistantRemote)
	case homeAssistantCover(HomeAssistantCover)

	init(from decoder: any Decoder) throws {
		let container = try decoder.container(keyedBy: TypeCodingKey.self)
		let type = try container.decode(String.self, forKey: .type)
		switch type {
		case "home_assistant_remote":
			self = try .homeAssistantRemote(HomeAssistantRemote(from: decoder))
		case "home_assistant_cover":
			self = try .homeAssistantCover(HomeAssistantCover(from: decoder))
		default:
			throw DecodingError.dataCorruptedError(forKey: .type, in: container, debugDescription: "Unsupported type: '\(type)'")
		}
	}

	enum TypeCodingKey: String, CodingKey {
		case type
	}

	struct HomeAssistantRemote: Decodable {
		let entityId: String
		let device: String
	}

	struct HomeAssistantCover: Decodable {
		let entityId: String
	}
}
