local item_sounds = require("__base__.prototypes.item_sounds")

--Creates one or multiple items with a minimum set of input data assuming default values
--ToDo: Validate input data
function angelsmods.functions.make_items(in_table)
	for k, input in pairs(in_table) do
		if input == nil then
			log("Warning: Item input '" .. k .. "' is nil.")
			else
			--Initialize return table
			local ret_table = { type = "item" }

			--Name & localized name
			if input.name == nil then
				log("Error: Item name is required.")
				return
			end
			if input.name == nil then
				log("Error: Item name is required.")
				return
				else
				ret_table.name = input.name
			end
			if input.localised_name ~= nil then
				ret_table.localised_name = input.localised_name
				else if input.localised_name == gen then
					ret_table.localised_name = { "", { "item-name." .. input.name } }
				end
			end

			--Icon Fallback
			if input.icon == nil then
				ret_table.icon = "__angelsassets__/icons/void.png"
				ret_table.icon_size = 32
				else
				ret_table.icon = input.icon
			end

			--Fuel Value and Category
			if input.fuel_value ~= nil then
				ret_table.fuel_value = input.fuel_value 
			end
			if input.fuel_category ~= nil then
				ret_table.fuel_category = input.fuel_category 
			end
			if input.fuel_value ~= nil and input.fuel_category == nil then
				ret_table.fuel_category = "chemical"
			end

			--Subgroups & Order
			if input.subgroup == nil then
				ret_table.subgroup = "intermediate-product"
				else
				ret_table.subgroup = input.subgroup
			end
			if input.order == nil then
				ret_table.order = "a[" .. input.name .. "]"
				else
				ret_table.order = input.order
			end

			--Sounds
			if input.move_sound == nil then
				ret_table.inventory_move_sound = item_sounds.mechanical_inventory_move
				else
				ret_table.inventory_move_sound = input.move_sound
			end
			if input.pick_sound == nil then
				ret_table.pick_sound = item_sounds.mechanical_inventory_pickup
				else
				ret_table.pick_sound = input.pick_sound
			end
			if input.drop_sound == nil then
				ret_table.drop_sound = item_sounds.mechanical_inventory_move
				else
				ret_table.drop_sound = input.drop_sound
			end

			--Stack Size & weight
			if input.stack_size == nil then
				ret_table.stack_size = angelsmods.triggers.stack_size
				else
				ret_table.stack_size = input.stack_size
			end
			if input.weight == nil then
				ret_table.weight = 1 * kg
				else
				ret_table.weight = input.weight * kg
			end

			if input.auto_recycle == nil then
				ret_table.auto_recycle = true
				else
				ret_table.auto_recycle = input.auto_recycle
			end

			data:extend({ ret_table })
		end
	end
end