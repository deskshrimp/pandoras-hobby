this.ph_warwolf_06_blueprint <- this.inherit("scripts/crafting/blueprint", {
	m = {},
	function create()
	{
		this.blueprint.create();
		this.m.ID = "blueprint.ph_warwolf_06";
		this.m.PreviewCraftable = this.new("scripts/items/accessory/wolf_item");
		this.m.Cost = 200;
		local ingredients = [
			{
				Script = "scripts/items/accessory/heavily_armored_warhound_item",
				Num = 1
			},
			{
				Script = "scripts/items/loot/growth_pearls_item",
				Num = 1
			}
		];
		this.init(ingredients);
	}

	function onCraft( _stash )
	{
		_stash.add(this.new("scripts/items/accessory/wolf_item"));
		
		//chance to return the armor or scraps
		local scraps = ::MSU.Class.WeightedContainer([
                    [50, "unhold_hide_item"],                    
                    [20, "wardog_heavy_armor_upgrade_item"],
                ]);                
				
		//50% chance to get nothing
		if(::Math.rand(0,100) < 50)
		{
			_stash.add(this.new("scripts/items/misc/" + scraps.roll() ));
		}
	}
});

