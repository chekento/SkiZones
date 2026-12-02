extends SceneTree
## 0.35 unit-only regression – does not modify existing live save formats.
const Catalog = preload("res://src/core/catalog.gd")
const Hospitality = preload("res://src/core/hospitality.gd")
const Offers = preload("res://src/core/building_offers_035.gd")
const Loans = preload("res://src/core/loan_options_035.gd")
var passed := 0
var failed := 0

func check(value: bool, description: String) -> void:
	if value:
		passed += 1
		print("PASS ",description)
	else:
		failed += 1
		push_error("FAIL "+description)

func _init() -> void:
	call_deferred("run")

func run() -> void:
	check(Offers.valid_catalog(),"Every operating business has real levelled offers; decorative buildings cannot invent sales")
	check(Offers.OFFERS.size()==Catalog.BUILDINGS.size()-Catalog.FESTIVE_BUILDINGS.size(),"Offer catalog covers all nondecorative buildings")
	for kind in Catalog.BUILDINGS:
		if kind in Catalog.FESTIVE_BUILDINGS:
			check(Offers.all_for(kind).is_empty() and Offers.active(kind,1).is_empty() and Offers.locked(kind,1).is_empty(),"Decorative building has no unsupported offers: "+kind)
			check(Offers.visit_sale({"kind":kind,"level":1},{"id":1,"group_size":4}).is_empty(),"Decorative building cannot create phantom sales: "+kind)
			check(not Offers.valid_sales({"kind":kind,"product_sales":{"fake":{"quantity":1,"revenue":10.0,"cost":0.0}}}),"Decorative building rejects forged sales: "+kind)
			continue
		var base: Array = Offers.active(str(kind),1)
		check(base.size()>0,"Baseline is immediately active for "+str(kind))
		check(Offers.active(str(kind),5).size() >= base.size(),"All upgrades preserve baseline in "+str(kind))
		check(Offers.locked(str(kind),1).size()>0,"At least one meaningful unlock remains for "+str(kind))
		for offer in Offers.all_for(str(kind)):
			check(Offers.sale_margin(offer) >= 0.0,"Sale price covers direct unit costs: "+str(kind)+"/"+str(offer.id))
	var schmarrn := Offers.active("schmarrn",1)
	check(schmarrn.any(func(item): return str(item.id)=="kaiserschmarrn"),"Kaiserschmarrn is offered from the start")
	check(not schmarrn.any(func(item): return str(item.id)=="churros"),"Churros require a higher building level")
	check(Offers.active("schmarrn",4).any(func(item): return str(item.id)=="croissant"),"Croissant unlocks in the Schmarrn shop")
	check(Offers.active("pizzeria",3).any(func(item): return str(item.id)=="pasta"),"Pizzeria unlocks Pasta")
	check(Offers.active("school",1).any(func(item): return str(item.id)=="beginners"),"Ski school starts with beginner course")
	check(Offers.active("school",5).any(func(item): return str(item.id)=="freeride"),"Advanced ski courses appear in higher levels")
	check(Offers.active("first_aid",1).any(func(item): return str(item.id)=="rescue"),"Bergwacht starts with core rescue service")
	check(Offers.active("maintenance",5).any(func(item): return str(item.id)=="sensors"),"Piste groomer upgrades are represented")
	for kind in ["schmarrn","pizzeria","restaurant","kiosk","cocoa","bar","disco","hotel","grand_hotel"]:
		check(Offers.active(kind,1).any(func(item): return str(item.category)=="drink"),"Beverage service exists on level 1 in "+kind)
	var price := Offers.price_report("schmarrn",4)
	check(float(price.sample_turnover)>float(price.sample_cost) and int(price.products)>0,"Sale mix has explicit cost and margin instead of pure bonus")
	var classic: Array = Hospitality.DEFAULT_PIZZAS.duplicate(true)
	check(Hospitality.valid_menu(classic),"Old three-pizza menus still validate without price fields")
	var edited: Array = classic.duplicate(true)
	for recipe in edited: recipe["price"]=18
	check(Hospitality.valid_menu(edited),"User-priced pizza menu is valid and save-compatible")
	var gourmet: Dictionary = {"name":"Premium Alpine","toppings":["tomato","cheese","truffle"],"price":24}
	var pizza: Dictionary = Hospitality.pizza_unit(gourmet)
	check(float(pizza.margin) > 0.0 and absf(float(pizza.cost)-(1.90+0.55+1.10+3.50))<0.03,"Ingredient unit cost is derived from actual chosen toppings")
	check(is_equal_approx(float(pizza.price), float(pizza.cost)+float(pizza.margin)),"Pizza price equals direct costs plus margin")
	edited[0]=gourmet
	var building: Dictionary = {"kind":"pizzeria","level":3,"pizza_menu":edited,"visits":0}
	var sale: Dictionary = Hospitality.pizza_sale(building,{"id":3,"group_size":2})
	check(float(sale.revenue)==48.0 and float(sale.cost)==2.0*float(pizza.cost),"Pizza purchase books actual two-person revenue and ingredient costs")
	check(Hospitality.valid_menu(edited),"Extra gourmet topping validates in upgraded pizzeria")
	var unfair: Array = edited.duplicate(true)
	unfair[0].price=4
	check(not Hospitality.valid_menu(unfair),"Menu rejects below-cost or out-of-range price")
	var extra: Array = edited.duplicate(true)
	extra.append({"name":"Cheese Delight","toppings":["tomato","cheese"],"price":14})
	check(Hospitality.valid_menu(extra) and extra.size()==4,"Four individual recipes can be saved on upgraded buildings")
	check(not Hospitality.valid_menu(extra.slice(0,2)),"Two recipe menus remain invalid")
	check(Loans.FIXED.size()==6,"There are exactly six named finance choices")
	check(Loans.REPAYMENT_MODES.size()==3,"All three repayment modes are modelled")
	for loan in Loans.FIXED:
		for tier in range(5):
			var quote := Loans.offer(str(loan.id),tier)
			check(bool(quote.get("ok",false)),"Loan quote is valid: "+str(loan.id)+", tier "+str(tier))
			if not bool(quote.get("ok",false)): continue
			var payments: Array = quote.daily_installments
			check(payments.size()==int(loan.days),"Daily installments cover the exact term: "+str(loan.id))
			check(is_zero_approx(float(payments.back().balance)),"Debt amortizes exactly to zero: "+str(loan.id))
			var principal_total := 0.0
			var interest_total := 0.0
			for payment in payments:
				principal_total += float(payment.principal)
				interest_total += float(payment.interest)
			check(absf(principal_total-float(loan.principal))<0.1,"Principal is conserved: "+str(loan.id))
			check(absf(interest_total-float(quote.total_interest))<0.1,"Interest is recorded once: "+str(loan.id))
	var hardship := Loans.offer("emergency",0)
	var easy := Loans.offer("emergency",4)
	check(bool(hardship.ok) and bool(easy.ok) and float(hardship.annual_rate)>float(easy.annual_rate),"Hard careers bear higher borrowing costs than very easy ones")
	for mode in Loans.REPAYMENT_MODES:
		var quote := Loans.offer("custom",2,120000,77,str(mode),7)
		check(bool(quote.get("ok",false)),"Custom loan supports "+str(mode))
		if bool(quote.get("ok",false)):
			check(is_zero_approx(float(quote.daily_installments.back().balance)),"Custom balance reaches zero for "+str(mode))
	check(not bool(Loans.offer("custom",2,1000,0,"annuity",0).get("ok",false)),"Invalid custom principal and term rejected")
	check(not bool(Loans.offer("custom",2,120000,77,"free_money",0).get("ok",false)),"Unknown repayment mode rejected")
	check(not bool(Loans.offer("unknown",2).get("ok",false)),"Unknown preset cannot be taken")
	print("RESULT: %d passed; %d failed" % [passed,failed])
	quit(1 if failed else 0)
