# VDD/VSS rings in the margin around the core
create_rectangular_rings -nets {VDD VSS} \
    -left_segment_layer metal6   -left_segment_width 1   -left_offset 0.5 \
    -right_segment_layer metal6  -right_segment_width 1  -right_offset 0.5 \
    -top_segment_layer metal5    -top_segment_width 1    -top_offset 0.5 \
    -bottom_segment_layer metal5 -bottom_segment_width 1 -bottom_offset 0.5

# two vertical VDD/VSS strap pairs across the core
create_power_straps -nets {VDD VSS} -layer metal6 -direction vertical \
    -width 1 -configure groups_and_step -num_groups 2 -step 7 -start_at 10

# metal1 rails that feed the standard cells
preroute_standard_cells -fill_empty_rows -remove_floating_pieces

verify_pg_nets
save_mw_cel -as power_done
