extends Control
## Annual Advent doors and New Year countdown use the OS local clock.
## No GPS permission, network request or game-time speedup is involved.
const L = preload("res://src/core/i18n.gd")
const AnnualFestival = preload("res://src/core/annual_festival.gd")
const Catalog = preload("res://src/core/catalog.gd")
const FloatingFrame = preload("res://src/ui/floating_window.gd")
const AdventHouse = preload("res://src/world/advent_house_043.gd")
var hud: CanvasLayer
var archive := AnnualFestival.new()
var window := FloatingFrame.new()
var scroll := ScrollContainer.new()
var contents := VBoxContainer.new()
var clock_label: Label
var _was_paused := false
var _clock_bucket := -1
var _calendar_state := ""

## Keep the calendar aligned with the actual four-column, six-row 3D facade.
## Narrow phone widths use smaller touch-safe cells instead of clipping doors.
static func door_button_width(viewport_width:float)->float:
	return 64.0 if viewport_width<450.0 else 90.0

const DOOR_ART := [
	"res://assets/seasonal/advent_poster_original.webp",
	"res://assets/seasonal/advent_poster_alt_01.webp",
	"res://assets/seasonal/christmas_poster_alt_01.webp",
]
static var _door_thumbnails: Dictionary = {}

static func _door_art(number:int)->Texture2D:
	var index: int=2 if number==24 else 1 if number==6 else number%2
	if not _door_thumbnails.has(index):
		var source := load(DOOR_ART[index]) as Texture2D
		if source==null:return null
		var art: Image=source.get_image()
		if art==null or art.is_empty():return null
		if art.is_compressed() and art.decompress()!=OK:return null
		var target_height: int=maxi(1,roundi(160.0*art.get_height()/art.get_width()))
		art.resize(160,target_height,Image.INTERPOLATE_LANCZOS)
		_door_thumbnails[index]=ImageTexture.create_from_image(art)
	return _door_thumbnails[index] as Texture2D

static func _door_panel(fill:Color,edge:Color)->StyleBoxFlat:
	var panel:=StyleBoxFlat.new()
	panel.bg_color=fill
	panel.border_color=edge
	panel.set_border_width_all(2)
	panel.set_corner_radius_all(8)
	panel.shadow_color=Color(0.03,0.07,0.12,0.34)
	panel.shadow_size=3
	panel.shadow_offset=Vector2(0,2)
	return panel

static func build_door_grid(now:Dictionary,claimed:Array,viewport_width:float,activate:Callable)->VBoxContainer:
	var grid:=VBoxContainer.new()
	grid.name="advent_door_grid"
	grid.size_flags_horizontal=Control.SIZE_SHRINK_CENTER
	grid.add_theme_constant_override("separation",7)
	var cell_width:float=minf(door_button_width(viewport_width),maxf(44.0,floor((viewport_width-100.0)/4.0)))
	for row in range(6):
		var stagger:=MarginContainer.new()
		stagger.add_theme_constant_override("margin_left",12 if row%2==1 else 0)
		stagger.add_theme_constant_override("margin_right",0 if row%2==1 else 12)
		grid.add_child(stagger)
		var line:=HBoxContainer.new()
		line.add_theme_constant_override("separation",6)
		stagger.add_child(line)
		for column in range(AdventHouse.COLUMNS):
			var number:int=row*AdventHouse.COLUMNS+column+1
			var owned:bool=claimed.has(number)
			var ready:bool=AnnualFestival.unlocked(now,number) and not owned
			var special:bool=number in [6,24]
			var edge:=Color("b6eee0") if owned else Color("f5d38e") if ready or special else Color("74839b")
			var fill:=Color("123631") if owned else Color("71374b") if special and ready else Color("255365") if ready else Color("263447")
			var button:=Button.new()
			button.name="Door_%02d" % number
			button.set_meta("door_number",number)
			button.set_meta("door_state","open" if owned else "ready" if ready else "locked")
			button.custom_minimum_size=Vector2(cell_width,78)
			button.disabled=not ready
			button.tooltip_text=("%02d" % number)+" · "+L.text("Geöffnet" if owned else "Bereit" if ready else "Noch gesperrt")
			for style in ["normal","disabled","focus","hover","pressed"]:
				var tint:Color=fill.lightened(0.16) if style=="hover" else fill.darkened(0.18) if style=="pressed" else fill
				button.add_theme_stylebox_override(style,_door_panel(tint,edge.lightened(0.24) if style=="focus" else edge))
			line.add_child(button)
			if owned:
				var backdrop:=TextureRect.new()
				backdrop.name="pmdd_art"
				backdrop.texture=_door_art(number)
				backdrop.expand_mode=TextureRect.EXPAND_IGNORE_SIZE
				backdrop.stretch_mode=TextureRect.STRETCH_KEEP_ASPECT_COVERED
				backdrop.mouse_filter=Control.MOUSE_FILTER_IGNORE
				button.add_child(backdrop)
				backdrop.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
				backdrop.offset_left=4
				backdrop.offset_top=4
				backdrop.offset_right=-4
				backdrop.offset_bottom=-4
				backdrop.modulate=Color(0.83,0.92,1.0,0.79)
			var number_label:=Label.new()
			number_label.name="number_label"
			number_label.text="%02d" % number
			number_label.horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
			number_label.vertical_alignment=VERTICAL_ALIGNMENT_CENTER
			number_label.mouse_filter=Control.MOUSE_FILTER_IGNORE
			number_label.add_theme_font_size_override("font_size",24)
			number_label.add_theme_color_override("font_color",Color("fff6df"))
			number_label.add_theme_color_override("font_outline_color",Color("12212d"))
			number_label.add_theme_constant_override("outline_size",7)
			button.add_child(number_label)
			number_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
			number_label.offset_bottom=-19
			var status:=Label.new()
			status.name="door_status"
			status.text="✓" if owned else "✦" if ready else "○"
			status.horizontal_alignment=HORIZONTAL_ALIGNMENT_CENTER
			status.vertical_alignment=VERTICAL_ALIGNMENT_CENTER
			status.mouse_filter=Control.MOUSE_FILTER_IGNORE
			status.add_theme_font_size_override("font_size",17)
			status.add_theme_color_override("font_color",edge)
			status.add_theme_color_override("font_outline_color",Color("12212d"))
			status.add_theme_constant_override("outline_size",6)
			button.add_child(status)
			status.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
			status.offset_top=42
			button.pressed.connect(activate.bind(number))
	return grid

func current_date() -> Dictionary:
	return AnnualFestival.device_now()

func _calendar_key(date: Dictionary) -> String:
	return "%d-%d-%d:%d" % [int(date.year),int(date.month),int(date.day),int(AnnualFestival.can_celebrate(date))]

func setup(owner_hud: CanvasLayer) -> void:
	hud=owner_hud
	set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	mouse_filter=Control.MOUSE_FILTER_STOP
	var veil := ColorRect.new()
	veil.color=Color(0.02,0.06,0.09,0.65)
	veil.mouse_filter=Control.MOUSE_FILTER_STOP
	add_child(veil)
	veil.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(window)
	window.setup(hud,L.text("Weihnachtszauber im SkiZones-Dorf"))
	window.close_requested.connect(close)
	window.body.add_child(scroll)
	scroll.size_flags_vertical=Control.SIZE_EXPAND_FILL
	scroll.horizontal_scroll_mode=ScrollContainer.SCROLL_MODE_DISABLED
	scroll.add_child(contents)
	contents.size_flags_horizontal=Control.SIZE_EXPAND_FILL
	contents.add_theme_constant_override("separation",12)
	hide()

func open() -> void:
	if not AnnualFestival.visible(current_date()): return
	if not visible:
		_was_paused=hud.game.paused
		hud.game.paused=true
	_rebuild()
	show()
	window._fit()

## Opening a physical 3D door uses the same atomically stored claim as
## the menu; tapping a locked or previously opened door grants nothing.
func open_world_door(number:int)->bool:
	if number<1 or number>24 or not AnnualFestival.visible(current_date()):return false
	var claimed: bool=_claim_door(number,current_date())
	open()
	return claimed

func _claim_door(number:int,now:Dictionary)->bool:
	var answer: Dictionary=archive.claim(number,now)
	var granted: bool=bool(answer.get("ok",false))
	if granted:
		hud.game.view.festival_scene.reveal_advent_door(number)
	hud.toast(L.text(str(answer.get("message",""))))
	return granted

func _claim_calendar_door(number:int)->void:
	var scroll_before: int=scroll.scroll_vertical
	_claim_door(number,current_date())
	_rebuild()
	scroll.set_deferred("scroll_vertical",scroll_before)

func close() -> void:
	if visible: hud.game.paused=_was_paused
	hide()
	hud.refresh()

func _clear() -> void:
	for child in contents.get_children():
		contents.remove_child(child)
		child.queue_free()

func _rebuild(date: Dictionary = {}) -> void:
	_clear()
	var now: Dictionary=current_date() if date.is_empty() else date
	_calendar_state=_calendar_key(now)
	var state: Dictionary=archive.overview(now)
	var stage: String=str(state.season)
	hud._label(contents,L.text("24 Türchen · jedes Jahr ein neuer Winter"),27,hud.TEAL,true)
	hud._label(contents,L.text("01.–24. Dezember. Vergangene Türchen bleiben bis Silvester einlösbar. Tür 6 und 24 enthalten besondere Geschenke."),16,hud.MUTED,true)
	hud._label(contents,L.text("Wintertaler: %d · Jahr %d") % [int(state.coins),int(state.year)],22,hud.INK,true)
	if stage=="advent" or stage=="christmas" or stage=="new_year_eve":
		hud._label(contents,"✓ "+L.text("Geöffnet")+"   ·   ✦ "+L.text("Bereit")+"   ·   ○ "+L.text("Noch gesperrt"),16,hud.INK,true)
		var grid: VBoxContainer=build_door_grid(now,state.claimed,get_viewport_rect().size.x,_claim_calendar_door)
		contents.add_child(grid)
	if stage=="new_year_eve":
		hud._label(contents,L.text("Silvester – gemeinsam in das neue Jahr!"),24,hud.TEAL,true)
		clock_label=hud._label(contents,L.text("Jahreswechsel am 31. Dezember") if int(now.day)<31 else "",32,hud.INK,true)
		_clock_bucket=-1
	elif stage=="new_year":
		hud._label(contents,L.text("Frohes neues Jahr!"),30,hud.TEAL,true)
	if stage in ["new_year_eve","new_year"]:
		var celebrate: Button=hud._button(contents,L.text("Jahreswechsel feiern · einmal im Jahr"),func():
			var result=archive.celebrate_new_year(current_date())
			hud.toast(L.text(str(result.message)))
			_rebuild()
		,true)
		celebrate.disabled=not AnnualFestival.can_celebrate(now) or bool(state.new_year_done)
	hud._label(contents,L.text("Weihnachtsgebäude selbst bauen"),22,hud.TEAL,true)
	for kind in Catalog.FESTIVE_BUILDINGS:
		var build_kind: String = kind
		var spec_build: Dictionary = Catalog.BUILDINGS[build_kind]
		var place: Button = hud._button(contents,L.text(spec_build.name)+" · "+hud.money_text(spec_build.cost)+" €",func():
			close()
			hud.building_choice.select(Catalog.BUILDINGS.keys().find(build_kind))
			hud.game.set_tool("building")
		)
		place.disabled = not hud.game.points.is_empty()
	hud._label(contents,L.text("Dekorationswerkstatt · freigeschaltete Gegenstände erscheinen während der Feiertage automatisch an geeigneten Plätzen."),18,hud.TEAL,true)
	for kind in AnnualFestival.DECORATIONS:
		var key: String=kind
		var spec: Dictionary=AnnualFestival.DECORATIONS[kind]
		var already: bool=state.owned.has(key)
		var button: Button=hud._button(contents,L.text(str(spec.name)) + (" ✓" if already else L.text(" · %d Wintertaler") % int(spec.price)),func():
			var result=archive.buy_decoration(key)
			hud.toast(L.text(str(result.message)))
			_rebuild()
		)
		button.disabled=already or int(state.coins)<int(spec.price)
	hud._label(contents,L.text("Diese Feiern folgen der lokalen Gerätezeit. Standortberechtigung wird nicht angefordert oder benötigt. Reisende sollten ihre Zeitzone im Gerät prüfen."),14,hud.MUTED,true)

func _process(_delta: float) -> void:
	if not visible: return
	var now: Dictionary=current_date()
	if AnnualFestival.season(now)=="":
		close()
		return
	# Refresh daily unlocks and both edges of the celebration window even if
	# the player keeps this paused overlay open across a calendar transition.
	if _calendar_key(now)!=_calendar_state:
		_rebuild(now)
	var current_second:=int(now.get("second",0))
	if current_second==_clock_bucket: return
	_clock_bucket=current_second
	if AnnualFestival.season(now)=="new_year_eve" and is_instance_valid(clock_label):
		var remaining:=AnnualFestival.countdown(now)
		if remaining>=0:
			clock_label.text=L.text("Neujahr in %02d:%02d:%02d") % [remaining/3600,(remaining%3600)/60,remaining%60]
