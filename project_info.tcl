# This is an automatically generated file used by digilent_vivado_checkout.tcl to set project options
set project_repo_path [file normalize [file dirname [info script]]]

proc register_local_board_files {} {
    global project_repo_path

    set board_repo_paths [get_param board.repoPaths]
    set registered_paths {}

    foreach candidate [list \
        [file join $project_repo_path board_files] \
        [file join $project_repo_path repo local board_files] \
    ] {
        set candidate [file normalize $candidate]
        if {![file isdirectory $candidate]} {
            continue
        }
        if {[lsearch -exact $board_repo_paths $candidate] == -1} {
            lappend board_repo_paths $candidate
        }
        lappend registered_paths $candidate
    }

    if {[llength $registered_paths] > 0} {
        puts "INFO: Registering local board files from $registered_paths"
        set_param board.repoPaths $board_repo_paths
    } else {
        puts "INFO: No local board_files directory found"
    }
}

proc set_project_properties_post_create_project {proj_name} {
    set project_obj [get_projects $proj_name]
    register_local_board_files
    set_property "part" "xc7z010clg400-1" $project_obj
    set_property "board_part" "digilentinc.com:zybo-z7-10:part0:1.1" $project_obj
    set_property "default_lib" "xil_defaultlib" $project_obj
    set_property "simulator_language" "Mixed" $project_obj
    set_property "target_language" "VHDL" $project_obj
}

proc set_project_properties_pre_add_repo {proj_name} {
    set project_obj [get_projects $proj_name]
    # default nothing
}

proc set_project_properties_post_create_runs {proj_name} {
    set project_obj [get_projects $proj_name]
	#Custom directives for synthesis and implementation
	set_property STEPS.PLACE_DESIGN.ARGS.DIRECTIVE ExtraTimingOpt [get_runs impl_1]
	set_property STEPS.PHYS_OPT_DESIGN.ARGS.DIRECTIVE Explore [get_runs impl_1]
	set_property STEPS.ROUTE_DESIGN.ARGS.DIRECTIVE RuntimeOptimized [get_runs impl_1]
	set_property STEPS.WRITE_BITSTREAM.ARGS.READBACK_FILE 0 [get_runs impl_1]
	set_property STEPS.WRITE_BITSTREAM.ARGS.VERBOSE 0 [get_runs impl_1]
}
