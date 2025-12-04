extends Node

var mobile_ads = null 
var death_count = 0

func _ready():
	
	if Engine.has_singleton("MobileAds"): 
		
		mobile_ads = Engine.get_singleton("MobileAds") 
		print("✅ MobileAds carregado!")
		
		load_interstitial()
	else:
		print("❌ MobileAds não disponível")

func load_interstitial():
	if mobile_ads:
		mobile_ads.load_interstitial()
		print("⏳ Carregando interstitial...")

func show_interstitial_on_death():
	death_count += 1
	
	if death_count % 2 == 0:
		if mobile_ads:
			print("📺 Mostrando anúncio...")
			mobile_ads.show_interstitial()
			await get_tree().create_timer(0.5).timeout
			load_interstitial()
	else:
		print("🎮 Morte " + str(death_count) + " - Sem anúncio desta vez")
