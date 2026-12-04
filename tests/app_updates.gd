extends SceneTree
const Catalog=preload("res://src/core/update_catalog.gd")
var passed:=0
var failed:=0
func check(ok: bool,title: String) -> void:
	if ok:passed+=1;print("PASS ",title)
	else:failed+=1;push_error("FAIL "+title)
func release(version: String) -> Dictionary:
	var tag: String="v"+version;var file: String="SkiZones-%s-android-arm64.apk"%version
	var base: String=Catalog.RELEASES+"/download/"+tag+"/"
	return {"tag_name":tag,"draft":false,"prerelease":true,"assets":[{"name":file,"browser_download_url":base+file},{"name":"manifest.json","browser_download_url":base+"manifest.json"}]}
func _init() -> void:
	check(Catalog.newer("v0.17.0","0.16.9") and Catalog.newer("0.10.0","0.9.99"),"Numeric versions are ordered correctly including two-digit components")
	check(not Catalog.newer("0.17.0","0.17.0") and not Catalog.newer("0.16.99","0.17.0"),"The updater never reinstalls the same version or selects a downgrade")
	check(not Catalog.newer("v0.18.0/../attack","0.17.0") and not Catalog.newer(null,"0.17.0"),"Malformed versions and path injection cannot become update targets")
	var old:=release("0.16.0");var fresh:=release("0.18.0");var chosen:=Catalog.select([old,fresh,release("0.17.0")],"0.17.0")
	check(chosen.get("version")=="0.18.0","The newest complete published build is selected even when GitHub labels the preview a prerelease")
	var draft:=release("0.20.0");draft.draft=true
	check(Catalog.select([draft,fresh],"0.17.0").version=="0.18.0","Drafts are excluded from the update channel")
	var bad:=release("0.21.0");bad.assets[0].browser_download_url="https://another.example/update.apk"
	check(Catalog.select([bad],"0.17.0").is_empty(),"Only APK URLs inside this repository's exact release are accepted")
	bad=release("0.21.0");bad.assets.pop_back()
	check(Catalog.select([bad],"0.17.0").is_empty() and Catalog.select({"message":"rate limit"},"0.17.0").is_empty(),"Incomplete releases and API error objects are not installable")
	var build: Dictionary={"version":"0.18.0","version_code":23,"file_name":chosen.file_name,"package":Catalog.PACKAGE,"architecture":"arm64-v8a","size_bytes":33000000,"sha256":"a".repeat(64)}
	check(not Catalog.manifest(build,chosen,22).is_empty(),"The matching architecture, package, size, version and checksum permit a newer build")
	for key in ["version","file_name","package","architecture","sha256"]:
		var invalid:=build.duplicate(true);invalid[key]="wrong"
		check(Catalog.manifest(invalid,chosen,22).is_empty(),"The manifest rejects a mismatched "+key)
	for value in [0,22,23.5,INF,"24"]:
		var invalid:=build.duplicate(true);invalid.version_code=value
		check(Catalog.manifest(invalid,chosen,22).is_empty(),"Invalid or old Android version code is rejected: "+str(value))
	for value in [-1,536870913,123.5,"33000000"]:
		var invalid:=build.duplicate(true);invalid.size_bytes=value
		check(Catalog.manifest(invalid,chosen,22).is_empty(),"Invalid APK size is rejected: "+str(value))
	var receipt: Dictionary={"version":1,"candidate":chosen.duplicate(true),"build":build.duplicate(true)}
	check(not Catalog.pending(receipt,"0.17.0",22).is_empty(),"A verified staged build retains all metadata needed after Android recreates the app")
	check(Catalog.pending(receipt,"0.18.0",23).is_empty(),"An already-installed pending update cannot be offered again")
	var invalid_receipt:=receipt.duplicate(true);invalid_receipt.candidate.apk="https://other.example/update.apk"
	check(Catalog.pending(invalid_receipt,"0.17.0",22).is_empty(),"Restoring a pending update cannot introduce a foreign download URL")
	check(Catalog.pending({"version":1,"candidate":"broken"},"0.17.0",22).is_empty(),"A damaged staged-update receipt is rejected safely")
	invalid_receipt=receipt.duplicate(true);invalid_receipt.build.version_code=22
	check(Catalog.pending(invalid_receipt,"0.17.0",22).is_empty(),"A stale receipt with an old Android version code is rejected")
	# December preview must be visible to existing public and device-candidate installs.
	var december:=Catalog.select([release("0.42.4"),release("0.42.5"),release("0.42.6")],"0.42.5")
	check(december.get("version")=="0.42.6" and december.get("file_name")=="SkiZones-0.42.6-android-arm64.apk","December preview is selected over the same-version device candidate")
	check(Catalog.select([release("0.42.6")],"0.42.4").get("version")=="0.42.6","Previous public installation also detects December preview")
	var december_build: Dictionary={"version":"0.42.6","version_code":63,"file_name":"SkiZones-0.42.6-android-arm64.apk","package":Catalog.PACKAGE,"architecture":"arm64-v8a","size_bytes":188704635,"sha256":"a".repeat(64)}
	check(not Catalog.manifest(december_build,december,62).is_empty() and not Catalog.manifest(december_build,december,61).is_empty(),"New Android code permits an update of both prior installs")
	check(Catalog.manifest(december_build,december,63).is_empty(),"Android code cannot reinstall a same-code APK")
	check(Catalog.select([release("0.42.6")],"0.42.6").is_empty(),"December release stops offering itself after installation")
	print("APP UPDATES: %d passed; %d failed"%[passed,failed]);quit(1 if failed else 0)
