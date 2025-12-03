local function patch_ingredients(ingredients)
    if not ingredients then return end
  
    for _, ing in pairs(ingredients) do
        if ing[1] == "electronic-circuit" then
            ing[1] = "bob-basic-circuit-board"
        elseif ing.name == "electronic-circuit" then
            ing.name = "bob-basic-circuit-board"
        end
    end
end

local function patch_recipe(recipe_name)
    local recipe = data.raw.recipe[recipe_name]
    if not recipe then return end

    patch_ingredients(recipe.ingredients)
end

if  data.raw.item["bob-basic-circuit-board"] then
    local locomotive_recipe = data.raw.recipe["mini-locomotive"]
    patch_ingredients(locomotive_recipe.ingredients)

    patch_recipe("mini-locomotive")
end

if mods["Mini-Trains-Lead-the-Way"] then
    patch_recipe("train-stop")
    patch_recipe("rail-signal")
    patch_recipe("rail-chain-signal")
end