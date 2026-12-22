extension HomeAssistantWebSocket.Api {
	enum Cover {
		struct SendCommand: HomeAssistantServiceCall {
			enum Command: String {
				case open = "open_cover"
				case close = "close_cover"
				case stop = "stop_cover"

				init(_ remoteCommand: Remote.SendCommand.ServiceData.Command) {
					switch remoteCommand {
					case .open:
						self = .open
					case .close:
						self = .close
					case .stop:
						self = .stop
					}
				}
			}

			var domain: String { "cover" }
			var service: String { command.rawValue }
			let serviceData: EmptyServiceData = .init()
			let entityId: String

			let command: Command
		}
	}
}
