extends SceneTree
const Calendar = preload("res://src/core/annual_festival.gd")
const FestivalArt = preload("res://src/world/festival_art.gd")
const Assets = preload("res://src/world/style_assets.gd")
const Foot = preload("res://src/core/foot_network.gd")
const Complex = preload("res://src/core/hotel_complex.gd")
const Resort = preload("res://src/core/resort.gd")
const Catalog = preload("res://src/core/catalog.gd")
const Needs = preload("res://src/core/guest_needs.gd")
const Activities = preload("res://src/core/building_activities.gd")
const Terrain = preload("res://src/core/terrain.gd")
const L = preload("res://src/core/i18n.gd")
var passed := 0
var failed := 0

func check(ok: bool, description: String) -> void:
	if ok: passed+=1; print("PASS ",description)
	else: failed+=1; push_error("FAIL "+description)

func _init() -> void:
	call_deferred("run")

func run() -> void:
	for style in ["alpine","comic","pastel","cinematic","crisp","bauhaus"]:
		var tree := FestivalArt.make("tree",style)
		var snowman := FestivalArt.make("snowman",style)
		var tree_bounds := tree.get_aabb()
		var snowman_bounds := snowman.get_aabb()
		check(tree.get_surface_count()==1 and tree_bounds.end.y>20.0 and tree_bounds.size.x<12.0,"Festive star retains a bounded single tree mesh: "+style)
		check(snowman.get_surface_count()==1 and snowman_bounds.end.z>2.9 and snowman_bounds.end.y<9.0,"Snowman has a forward carrot and compact winter silhouette: "+style)
		var tree_vertices: PackedVector3Array = tree.surface_get_arrays(0)[Mesh.ARRAY_VERTEX]
		var tip_faces := 0
		for point in tree_vertices:
			if point.y>18.6 and absf(point.z)>0.3: tip_faces+=1
		check(tip_faces>=2,"Tree star is sculpted on both sides: "+style)
	# These are normal permanent construction assets, not automatic holiday props.
	var festive := Resort.new()
	festive.new_game(false)
	festive.campaign.mode="free"
	for kind in Catalog.FESTIVE_BUILDINGS:
		check(Catalog.building_order().has(kind) and Catalog.building_group(kind)=="Weihnachten & Winterfest","Festive building appears in its own catalog category: "+kind)
		var footprint: Vector2 = Foot.base_building_size({"kind":kind})
		var dimensions: Vector3 = Assets.dimensions(kind)
		check(footprint==Vector2(dimensions.x,dimensions.z),"Festive footprint matches construction preview: "+kind)
		for style in ["alpine","comic","monochrome"]:
			var mesh: ArrayMesh = Assets.building(kind,1,Color.WHITE,style)
			check(mesh!=null and mesh.get_surface_count()>0 and mesh.get_aabb().size.y>2,"Actual festive model builds in style "+style+": "+kind)
		var site: Dictionary = {}
		for radius in [42.0,58.0,74.0,90.0,106.0]:
			if not site.is_empty(): break
			for i in range(24):
				var at: Vector2 = Terrain.BASE + Vector2.from_angle(float(i)*TAU/24.0)*radius
				for rotation in range(4):
					if festive.preview_building(kind,at,rotation).ok:
						site={"point":at,"rotation":rotation}
						break
				if not site.is_empty(): break
		check(not site.is_empty(),"A real connected construction site exists: "+kind)
		if site.is_empty(): continue
		var money_before: float = festive.money
		var result: Dictionary = festive.build_building(kind,site.point,site.rotation)
		check(result.ok and festive.money==money_before,"Free mode places festive architecture without charging: "+kind)
		if not result.ok: continue
		check(not Activities.start(festive,int(festive.buildings[-1].id)).ok,"Placed decorative building cannot start a phantom paid shift: "+kind)
		check(not festive.preview_building(kind,site.point,site.rotation).ok,"Construction prevents overlapping festive buildings: "+kind)
		check(not festive.upgrade_check(int(festive.buildings[-1].id)).ok,"Decorative building has no unsupported upgrade levels: "+kind)
	var restored := Resort.new()
	var saved_festive: Dictionary = festive.snapshot()
	check(restored.restore(saved_festive).ok,"Festive construction round-trips through actual resort save schema")
	for kind in Catalog.FESTIVE_BUILDINGS:
		check(restored.building_count(kind)==1,"Reload preserves placed festive building: "+kind)
		if restored.building_count(kind)==1:
			var placed: Dictionary = restored.buildings.filter(func(item):return item.kind==kind)[0]
			check(restored.demolish(int(placed.id)).ok and restored.building_count(kind)==0,"Placed festive building can be demolished: "+kind)
	var cal:=Calendar.new()
	cal.path="user://winter_festival_025_test.cfg"
	DirAccess.remove_absolute(ProjectSettings.globalize_path(cal.path))
	var dec6: Dictionary={"year":2026,"month":12,"day":6,"hour":12,"minute":0,"second":0}
	var dec24: Dictionary={"year":2026,"month":12,"day":24,"hour":15,"minute":0,"second":0}
	var dec31: Dictionary={"year":2026,"month":12,"day":31,"hour":23,"minute":59,"second":57}
	check(Calendar.season({"year":2026,"month":11,"day":30})=="" and Calendar.season({"year":2027,"month":1,"day":2})=="","Winter event stays disabled outside its annual dates")
	# Promotional signs start on Nov 1; the real calendar starts on Dec 1.
	check(Calendar.preview_poster({"year":2026,"month":11,"day":1}) and Calendar.preview_poster({"year":2026,"month":11,"day":30}),"November is a poster-only pre-advertising phase")
	check(not Calendar.visible({"year":2026,"month":11,"day":30}) and not Calendar.unlocked({"year":2026,"month":11,"day":30},1),"No Advent event or calendar door can open in November")
	check(not Calendar.preview_poster({"year":2026,"month":12,"day":1}) and Calendar.season({"year":2026,"month":12,"day":1})=="advent" and Calendar.unlocked({"year":2026,"month":12,"day":1},1),"December 1 activates Advent and the calendar")
	check(Calendar.season({"year":2026,"month":12,"day":26})=="christmas" and Calendar.season({"year":2026,"month":12,"day":27})=="new_year_eve","New Year artwork starts December 27, not 31")
	check(Calendar.season({"year":2027,"month":1,"day":1})=="new_year" and Calendar.season({"year":2027,"month":1,"day":2})=="","January 1 ends New Year season at midnight")
	check(Calendar.season(dec6)=="advent" and Calendar.unlocked(dec6,6) and not Calendar.unlocked(dec6,7),"Advent unlocks daily by device-local calendar day")
	check(Calendar.reward(6)>Calendar.reward(5) and Calendar.reward(24)>Calendar.reward(6),"Nikolaus and Christmas Eve provide distinctive larger gifts")
	check(cal.claim(6,dec6).ok and not cal.claim(6,dec6).ok,"The same yearly Advent door pays exactly once")
	check(not cal.claim(24,dec6).ok and cal.claim(24,dec24).ok,"December 24 cannot be accessed before its date")
	var saved:=Calendar.new()
	saved.path=cal.path
	check(saved.overview(dec24).claimed.has(24) and saved.overview(dec24).claimed.has(6),"Annual claims survive fresh instances and cannot be reset by game saves")
	check(saved.claim(6,{"year":2027,"month":12,"day":6,"hour":12,"minute":0,"second":0}).ok,"A new calendar year opens the same Advent door again")
	check(Calendar.countdown(dec31)==3 and Calendar.season(dec31)=="new_year_eve","New Year's countdown uses real local seconds, not game minutes")
	check(not saved.celebrate_new_year({"year":2026,"month":12,"day":31,"hour":22,"minute":0,"second":0}).ok,"Early New Year's celebration is refused")
	check(Calendar.can_celebrate({"year":2026,"month":12,"day":31,"hour":23,"minute":55,"second":0}) and not Calendar.can_celebrate({"year":2027,"month":1,"day":1,"hour":1,"minute":0,"second":0}),"The same celebration window opens at 23:55 and closes at 01:00")
	check(not Calendar.can_celebrate({"year":2026,"month":12,"day":31,"hour":23,"minute":99,"second":0}),"Invalid clock fields cannot claim a yearly celebration")
	var first_party=saved.celebrate_new_year({"year":2027,"month":1,"day":1,"hour":0,"minute":0,"second":1})
	check(first_party.ok and not saved.celebrate_new_year({"year":2027,"month":1,"day":1,"hour":0,"minute":12,"second":0}).ok,"New Year party happens once for a yearly event")
	check(saved.celebrate_new_year({"year":2028,"month":1,"day":1,"hour":0,"minute":15,"second":0}).ok,"A separate year may hold the annual party again")
	var currency_before: int=int(saved.overview(dec24).coins)
	var bought=saved.buy_decoration("star")
	check(bought.ok and saved.overview(dec24).owned.has("star") and saved.overview(dec24).coins<currency_before,"Decorations persist and consume hard-capped earned winter tokens")
	check(not saved.buy_decoration("star").ok,"One decoration cannot be bought twice")
	for kind in ["fitness","souvenir","watchmaker","craftshop"]:
		check(Catalog.BUILDINGS.has(kind) and Needs.SERVICES.has(kind) and not Activities.spec(kind).is_empty(),"New village trade is a playable, service-capable business: "+kind)
	var model:=Resort.new()
	model.new_game(false)
	model.campaign.mode="career" # exact connector charge is a career rule
	model.money=50000
	model.buildings=[
		{"id":1001,"kind":"hotel","point":Terrain.pack(Vector2(110,240)),"rotation":0,"enabled":true,"level":1},
		{"id":1002,"kind":"fitness","point":Terrain.pack(Vector2(154,240)),"rotation":0,"enabled":true,"level":1},
		{"id":1003,"kind":"spa","point":Terrain.pack(Vector2(198,240)),"rotation":0,"enabled":true,"level":1},
		{"id":1004,"kind":"souvenir","point":Terrain.pack(Vector2(245,240)),"rotation":0,"enabled":true,"level":1}]
	model._invalidate()
	check(Complex.valid_all(model.buildings),"Legacy standalone hotel buildings are valid without new fields")
	L.configure("en")
	var first=Complex.attach(model,1001,1002)
	check(first.ok and int(model.asset(1002).hotel_attachment.slot)==1 and int(model.money)==45500,"Adjacent fitness club docks as linear hotel module for one connector payment")
	check(first.message=="Independent business is now module 1 of the hotel complex.","A numbered hotel-module confirmation uses the selected language")
	L.configure("de")
	check(not Complex.attach(model,1001,1004).ok,"A nonadjacent service cannot skip the end of the linear hotel")
	check(Complex.attach(model,1001,1003).ok and Complex.ordered(model.buildings,1001).size()==2,"A spa can extend the modular hotel line")
	check(Complex.valid_all(model.buildings),"A fully connected two-module hotel passes persistent schema checks")
	check(not Complex.detach(model,1001,1002).ok and Complex.detach(model,1001,1003).ok,"Removing a middle module cannot orphan the remaining chain")
	var invalid=model.buildings.duplicate(true)
	invalid[1].hotel_attachment.after_id=99999
	check(not Complex.valid_all(invalid),"Broken or forged attachment references fail safe validation")
	check(model.demolish(1001).get("ok",false)==false,"Hotel demolition is prevented until its attached businesses are detached")
	check(Complex.detach(model,1001,1002).ok and Complex.valid_all(model.buildings),"Module detach does not demolish the operating business")
	model.campaign.mode="free"
	model.money=0
	check(Complex.attach(model,1001,1002).ok and model.money==0,"A real free-build hotel connector works without research or money even while paused")
	DirAccess.remove_absolute(ProjectSettings.globalize_path(cal.path))
	print("RESULT: %d passed; %d failed" % [passed,failed])
	quit(1 if failed else 0)
