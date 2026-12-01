extends SceneTree
## This exercises an actual rendered mountain and touch-screen camera ray,
## not just AdventHouse's mathematical door index.
const AdventHouse=preload("res://src/world/advent_house_043.gd")
const Terrain=preload("res://src/core/terrain.gd")
var game:Node
var passed:int=0
var failed:int=0
func _init()->void:call_deferred("run")
func check(ok:bool,msg:String)->void:
	if ok:passed+=1;print("PASS ",msg)
	else:failed+=1;push_error("FAIL "+msg)

func capture(style:String)->void:
	if DisplayServer.get_name()=="headless":return
	await process_frame
	await RenderingServer.frame_post_draw
	DirAccess.make_dir_recursive_absolute("res://build/qa")
	var img:Image=root.get_texture().get_image()
	check(img!=null and img.save_png("res://build/qa/advent-house-043-"+style+".png")==OK,"Actual Advent house screenshot: "+style)

func run()->void:
	game=load("res://scenes/main.tscn").instantiate()
	root.add_child(game)
	await process_frame
	game.start_game(true)
	game.paused=true
	game.set_process(false)
	game.view.set_process(false)
	var scene=game.view.festival_scene
	scene.store.path="user://advent_house_043_scene.cfg"
	DirAccess.remove_absolute(ProjectSettings.globalize_path(scene.store.path))
	scene.qa_date_override={"year":2026,"month":11,"day":30,"hour":12,"minute":0,"second":0}
	scene.build(game.view)
	check(scene.advent_house==null,"No Advent house before December 1")
	check(scene.holiday_plaza==null,"No Nikolaus or Christmas host is spawned in November")
	scene.qa_date_override={"year":2026,"month":12,"day":6,"hour":12,"minute":0,"second":0}
	for style in ["alpine","comic","monochrome"]:
		game.view.set_visual_style(style)
		scene.build(game.view)
		var house:Node3D=scene.advent_house
		check(is_instance_valid(house),style+" generates an actual 24-door resort building")
		check(is_instance_valid(scene.holiday_plaza) and scene.holiday_plaza.get_meta("festival_event","")=="nikolaus",style+" places the Nikolaus sculpture at the real winter market")
		if not is_instance_valid(house):continue
		check(house.get_meta("festival_clearance",0.0)==20.0 and house.get_meta("festival_kind","")=="advent_house",style+" records a non-overlapping holiday building footprint")
		var camera:Camera3D=game.view.camera
		# Move the actual game camera to the front, then project individual
		# door centers onto the phone screen and pick them with screen rays.
		camera.global_position=house.to_global(Vector3(0,17,96))
		camera.look_at(house.to_global(Vector3(0,15,0)),Vector3.UP)
		for number in [1,6,12,24]:
			var surface:Vector3=house.to_global(AdventHouse.door_center(number))
			var tap:Vector2=camera.unproject_position(surface)
			check(scene.pick_advent_door(camera,tap)==number,style+" camera touch selects numbered door "+str(number))
		# From behind, a screen ray can intersect the facade plane through
		# the building. It must not award an invisible December door.
		camera.global_position=house.to_global(Vector3(0,17,-96))
		camera.look_at(house.to_global(Vector3(0,15,0)),Vector3.UP)
		var rear_tap:Vector2=camera.unproject_position(house.to_global(AdventHouse.door_center(6)))
		check(scene.pick_advent_door(camera,rear_tap)==0,style+" rear camera cannot pick a hidden Advent door")
		camera.global_position=house.to_global(Vector3(0,17,96))
		camera.look_at(house.to_global(Vector3(0,15,0)),Vector3.UP)
		await capture(style)
	check(scene.store.claim(6,{"year":2026,"month":12,"day":6}).ok,"December 6 door opens in real annual archive")
	scene.build(game.view)
	check(scene.advent_house!=null and (scene.advent_house.get_node("door_6") as Node3D).rotation.y< -1.0,"Rebuilding the real resort leaves a claimed 3D door open")
	scene.qa_date_override={"year":2026,"month":12,"day":25,"hour":12,"minute":0,"second":0}
	scene.build(game.view)
	check(is_instance_valid(scene.holiday_plaza) and scene.holiday_plaza.get_meta("festival_event","")=="christmas_day","The resort market switches from Nikolaus to its Christmas sculpture")
	# Real wall-clock rollover must refresh the existing scene without relaunch.
	scene.qa_date_override={"year":2026,"month":12,"day":30,"hour":23,"minute":0,"second":0}
	scene.build(game.view)
	check(scene.firework_nodes.is_empty(),"December 30 retains New Year decoration without premature fireworks")
	scene.qa_date_override={"year":2026,"month":12,"day":31,"hour":22,"minute":59,"second":59}
	scene.build(game.view)
	check(scene.firework_nodes.is_empty(),"No fireworks before the actual New Year evening")
	scene.qa_date_override={"year":2026,"month":12,"day":31,"hour":23,"minute":0,"second":0}
	scene.update(game.view,12.0)
	check(scene.firework_nodes.size()==3,"Hour boundary triggers fireworks without a restart")
	scene.qa_date_override={"year":2027,"month":1,"day":1,"hour":0,"minute":30,"second":0}
	scene.update(game.view,12.0)
	check(scene.firework_nodes.size()==3,"New Year midnight retains festive fireworks")
	scene.qa_date_override={"year":2027,"month":1,"day":1,"hour":1,"minute":0,"second":0}
	scene.update(game.view,12.0)
	check(scene.firework_nodes.is_empty(),"Fireworks end automatically at 01:00 without a restart")
	scene.qa_date_override={"year":2027,"month":1,"day":2}
	scene.build(game.view)
	check(scene.advent_house==null,"Advent house disappears after January 1 without modifying the career")
	check(scene.holiday_plaza==null,"Holiday plaza automatically disappears after Christmas, independent of career saves")
	DirAccess.remove_absolute(ProjectSettings.globalize_path(scene.store.path))
	game.queue_free()
	await process_frame
	print("RESULT: %d passed; %d failed" % [passed,failed])
	quit(1 if failed else 0)
