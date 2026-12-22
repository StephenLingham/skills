extends SceneTree
const EXPECTED = {"mage":["Idle","Walk","Cast"], "golem":["Idle","Walk","Slam"], "chest":["Open"], "ghost":["Hover"], "spider":["Skitter"], "slime":["Bounce"], "tree":["Sway"], "crystal":["Float"], "staff":[], "sword":[]}
const Controller = preload("res://controller.gd")
var errors := 0

func require(ok: bool, label: String) -> void:
    if not ok:
        errors += 1
        push_error(label)

func _initialize() -> void:
    call_deferred("run")

func run() -> void:
    var args := OS.get_cmdline_user_args()
    var count := int(args[0]) if args.size() else 1
    if count < 1 or count > 500:
        quit(2)
        return
    for key in EXPECTED:
        var packed := load("res://%s.glb" % key) as PackedScene
        if packed == null:
            require(false, key + " missing")
            continue
        var model := packed.instantiate()
        root.add_child(model)
        var meshes := model.find_children("*","MeshInstance3D",true,false)
        require(not meshes.is_empty(),key+" no mesh")
        var bones := model.find_children("*","Skeleton3D",true,false)
        if key == "mage":
            require(not bones.is_empty() and bones[0].get_bone_count()>0, "mage missing rig")
        var players := model.find_children("*","AnimationPlayer",true,false)
        for clip in EXPECTED[key]:
            if players.is_empty() or not players[0].has_animation(clip):
                require(false, key+" missing "+clip)
                continue
            var p: AnimationPlayer = players[0]
            var a := p.get_animation(clip)
            require(a.length>0 and a.get_track_count()>0,key+" empty "+clip)
            p.play(clip)
            for fraction in [0.0,0.25,0.5,0.75,1.0]:
                p.seek(a.length*fraction,true)
                for mesh in meshes:
                    require(mesh.global_transform.is_finite(),key+" invalid mesh pose")
                for rig in bones:
                    for i in rig.get_bone_count():
                        require(rig.get_bone_global_pose(i).is_finite(),key+" invalid pose")
            p.stop()
        print(key," meshes=",meshes.size()," rigs=",bones.size()," clips=",players[0].get_animation_list() if players else [])
        model.free()
        if key != "mage":
            continue
        var wrapper := Controller.new()
        wrapper.name = "Mage"
        var child := packed.instantiate()
        wrapper.add_child(child)
        child.owner = wrapper
        var scene := PackedScene.new()
        require(scene.pack(wrapper)==OK and ResourceSaver.save(scene,"res://mage_actor.tscn")==OK,"wrapper save failed")
        wrapper.free()
        var group := Node3D.new()
        root.add_child(group)
        var actor_scene := load("res://mage_actor.tscn") as PackedScene
        if not actor_scene:
            quit(1)
            return
        for i in count:
            var actor = actor_scene.instantiate()
            group.add_child(actor)
            actor.position = Vector3(i%25,0,floori(i/25.0))*2.5
            actor.set_moving(true)
            require(actor.play_action("Cast"),"cast failed")
            require(not actor.play_action("Cast"),"duplicate action")
            if i%2==0:
                actor.cancel_action()
            elif actor.player:
                actor.player.advance(10.0)
            require(actor.player != null and actor.player.current_animation=="Walk","locomotion recovery")
        await process_frame
        group.free()
    print("Actors per test: ", count, " failures: ", errors)
    quit(1 if errors else 0)
