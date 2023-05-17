extends Node

const API_KEY := "AIzaSyBe1LGsQvMdbj8wyfErCHgH2buovmc8AJE"
const PROJECT_ID := "keyboundleaderboard"

const REGISTER_URL := "https://www.googleapis.com/identitytoolkit/v3/relyingparty/signupNewUser?key=%s" % API_KEY
const LOGIN_URL := "https://www.googleapis.com/identitytoolkit/v3/relyingparty/verifyPassword?key=%s" % API_KEY
const FIRESTORE_URL := "https://firestore.googleapis.com/v1/projects/%s/databases/(default)/documents/" % PROJECT_ID

var user_info := {"token": ""}


func _get_user_info(result: Array) -> Dictionary:
	var jsn = JSON.new()
	var parse_result := jsn.parse(result[3].get_string_from_ascii(), true)
	var result_body = jsn.parse_string(jsn.get_parsed_text()) as Dictionary
	return {
		"token": result_body.idToken,
		"id": result_body.localId
	}

func _get_request_headers() -> PackedStringArray:
	return PackedStringArray([
		"Content-Type: application/json",
		"Authorization: Bearer %s" % user_info.token
	])

func register(email: String, password: String, http: HTTPRequest) -> void:
	var body := {
		"email": email,
		"password": password,
	}
	http.request(REGISTER_URL, [], HTTPClient.METHOD_POST, JSON.stringify(body))
	var result := await http.request_completed as Array
	if result[1] == 200:
		user_info = _get_user_info(result)


func login(email: String, password: String, http: HTTPRequest) -> void:
	var body := {
		"email": email,
		"password": password,
		"returnSecureToken": true
	}
	http.request(LOGIN_URL, [], HTTPClient.METHOD_POST, JSON.stringify(body))
	var result := await http.request_completed as Array
	if result[1] == 200:
		user_info = _get_user_info(result)


func save_document(path: String, fields: Dictionary, http: HTTPRequest) -> void:
	var document := { "fields": fields }
	var body := JSON.stringify(document)
	var url := FIRESTORE_URL + path
	http.request(url, _get_request_headers(), HTTPClient.METHOD_POST, body)


func get_document(path: String, http: HTTPRequest) -> void:
	var url := FIRESTORE_URL + path
	http.request(url, _get_request_headers(), HTTPClient.METHOD_GET)


func update_document(path: String, fields: Dictionary, http: HTTPRequest) -> void:
	var document := { "fields": fields }
	var body := JSON.stringify(document)
	var url := FIRESTORE_URL + path
	http.request(url, _get_request_headers(), HTTPClient.METHOD_PATCH, body)


func delete_document(path: String, http: HTTPRequest) -> void:
	var url := FIRESTORE_URL + path
	http.request(url, _get_request_headers(), HTTPClient.METHOD_DELETE)
