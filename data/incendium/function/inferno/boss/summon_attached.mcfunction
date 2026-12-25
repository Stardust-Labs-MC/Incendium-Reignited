# shield summons


    # helmet
    summon armor_stand ~ ~ ~ {NoGravity: 1b, Invulnerable: 1b, DisabledSlots: 4144959, Pose: {}, Invisible: 1b, Tags: ["in.inferno_attached","in.inferno_entity", "in.inferno_helmet"], Marker: 1b, Rotation: [-130.0f, 0.0f], equipment:{head:{id: "minecraft:netherite_helmet", count: 1b, components: {custom_model_data:{floats:[]}, enchantments:{"minecraft:protection":4},custom_name:'"Inferno Helmet"'}}},attributes:[{id:scale,base:1.1}]}

    # shield 1
    summon item_display ~ ~ ~ {teleport_duration:1,item_display:"thirdperson_righthand",transformation:{left_rotation:[1,1,1,0],right_rotation:[1,1,1,0],scale:[1.1,1.1,1.1],translation:[-0.75,0.2,1]},item:{id:"shield",components:{custom_model_data:{floats:[1450500]},base_color:"white",banner_patterns:[{pattern: 'half_horizontal_bottom', color: 'red'}, {pattern: 'rhombus', color: 'red'}, {pattern: 'small_stripes', color: 'yellow'}, {pattern: 'small_stripes', color: 'yellow'}, {pattern: 'half_horizontal', color: 'red'}, {pattern: 'cross', color: 'red'}, {pattern: 'skull', color: 'red'}, {pattern: 'skull', color: 'yellow'}, {pattern: "gradient", color: 'red'}, {pattern: 'skull', color: 'yellow'}, {pattern: 'gradient_up', color: 'red'}]}},Tags: ["in.inferno_attached","in.inferno_entity", "in.shield", "in.shield1"], Rotation: [42.0f, 0.0f]}

    # shield 2
    summon item_display ~ ~ ~ {teleport_duration:1,item_display:"thirdperson_righthand",transformation:{left_rotation:[1,1,1,0],right_rotation:[1,1,1,0],scale:[1.1,1.1,1.1],translation:[-0.75,0.2,1]},item:{id:"shield",components:{custom_model_data:{floats:[1450500]},base_color:"white",banner_patterns:[{pattern: 'half_horizontal_bottom', color: 'red'}, {pattern: 'rhombus', color: 'red'}, {pattern: 'small_stripes', color: 'yellow'}, {pattern: 'small_stripes', color: 'yellow'}, {pattern: 'half_horizontal', color: 'red'}, {pattern: 'cross', color: 'red'}, {pattern: 'skull', color: 'red'}, {pattern: 'skull', color: 'yellow'}, {pattern: "gradient", color: 'red'}, {pattern: 'skull', color: 'yellow'}, {pattern: 'gradient_up', color: 'red'}]}},Tags: ["in.inferno_attached","in.inferno_entity", "in.shield", "in.shield2"], Rotation: [9.0f, 0.0f]}

    # shield 3
    summon item_display ~ ~ ~ {teleport_duration:1,item_display:"thirdperson_righthand",transformation:{left_rotation:[1,1,1,0],right_rotation:[1,1,1,0],scale:[1.1,1.1,1.1],translation:[-0.75,0.2,1]},item:{id:"shield",components:{custom_model_data:{floats:[1450500]},base_color:"white",banner_patterns:[{pattern: 'half_horizontal_bottom', color: 'red'}, {pattern: 'rhombus', color: 'red'}, {pattern: 'small_stripes', color: 'yellow'}, {pattern: 'small_stripes', color: 'yellow'}, {pattern: 'half_horizontal', color: 'red'}, {pattern: 'cross', color: 'red'}, {pattern: 'skull', color: 'red'}, {pattern: 'skull', color: 'yellow'}, {pattern: "gradient", color: 'red'}, {pattern: 'skull', color: 'yellow'}, {pattern: 'gradient_up', color: 'red'}]}},Tags: ["in.inferno_attached","in.inferno_entity", "in.shield", "in.shield3"], Rotation: [-84.0f, 0.0f]}

    # shield 4
    summon item_display ~ ~ ~ {teleport_duration:1,item_display:"thirdperson_righthand",transformation:{left_rotation:[1,1,1,0],right_rotation:[1,1,1,0],scale:[1.1,1.1,1.1],translation:[-0.75,0.2,1]},item:{id:"shield",components:{custom_model_data:{floats:[1450500]},base_color:"white",banner_patterns:[{pattern: 'half_horizontal_bottom', color: 'red'}, {pattern: 'rhombus', color: 'red'}, {pattern: 'small_stripes', color: 'yellow'}, {pattern: 'small_stripes', color: 'yellow'}, {pattern: 'half_horizontal', color: 'red'}, {pattern: 'cross', color: 'red'}, {pattern: 'skull', color: 'red'}, {pattern: 'skull', color: 'yellow'}, {pattern: "gradient", color: 'red'}, {pattern: 'skull', color: 'yellow'}, {pattern: 'gradient_up', color: 'red'}]}},Tags: ["in.inferno_attached","in.inferno_entity", "in.shield", "in.shield4"], Rotation: [-144.0f, 0.0f]}

# pivot
    # inferno teleports shields to itself
    # shields rotate around this point
    # serves as the centerpoint of the arena
    # used in a lot of movement and postioning

summon marker ~ ~ ~ {Tags:["in.pivot","in.inferno_attached"]}

