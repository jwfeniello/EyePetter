# EyePet fur on the US disc



The child pet combines surface shells, fins and simulated ribbons. The default effect specifies the processing order directly in its shader node. The SPU job's named functions independently identify the constraints and geometry builders.



| Stage in the default effect | Evidence and parameters |

|---|---|

| FurShaperProcessStage | First stage listed in the FurShader node. |

| FurVerletProcessStage | Acceleration (0, -9.8, 0), a 0.01666667-second timestep, at most four iterations and zero minimum convergence. |

| FurRibbonProcessStage | References the pet model, length scale 1, random length scale 0.23, up to 12 iterations, root stiffness 0.7, root frizz 0.28, root tension 0.22 and tip stiffness 0.5. Its collision plane is (0, 1, 0, 0). |

| FurShellRenderStage0 | The default configuration requests four shells. Its SPU ProcessElements calls BuildFinGeometry. |

| FurRibbonRenderStage | The SPU ProcessElements calls BuildGeometry. The symbol map also names GenerateSortBuffer and GenerateIndexBuffer. |



The ribbon stage takes separate maps for emission (RibbonBaldness), stiffness, clumping, length, hair type and grooming angles. The default clump modulus is 8 and the clump factor is zero. This separates the engine's ability to clump strands from the strength selected by this preset. The game also ships regional body masks and style presets. The main inputs are in raw/release/pets/pet1_child/fur/default and raw/eyetoysdk/textures/fur.



## Executable evidence



The PPU executable contains a plaintext SPU symbol map at rebuilt ELF file offset 0x2129580. A job image at file offset 0x1e68080 matches the symbols. SPU relative branches can be checked by adding the job base to the call-site offset in fur_calls.txt. Nine direct branches between named fur routines independently match that placement.



RibbonProcessStage::ProcessElements calls UpdateStiffnessConstraints and ApplyStiffnessConstraints at job offsets 0xbb44 and 0xbb4c. At 0xbbb4 and 0xbbbc it calls UpdateClumpingConstraints and ApplyClumpingConstraints. At 0xbc44 it calls UpdatePositionConstraints, at 0xbcac ApplyPositionConstraintsWithMass, and at 0xbce4 ApplyHairData. These are static call sites. The preset controls which conditional paths run. At 0xfd4c the ribbon renderer calls BuildGeometry. At 0x1182c the shell renderer calls BuildFinGeometry. The full map and resolved direct calls are in fur_spu_symbols.txt and fur_calls.txt. tools/fur_calls.py recreates them from work/EBOOT.elf.



## Baked hair records



Both child-pet HAIR files are XML and contain 3,440 records, each 64 bytes, serialized as pipe-delimited decimal bytes. The first three big-endian floats form a unit vector to within 0.000001 on both files. Float offset 0x24 is 0.8 across both sets. Other floats, packed bytes and indices are present. The role of every field still needs confirmation from data-flow analysis. converted/raw/release/pets/pet1_child/models contains the records as binary and CSV alongside the model exports. The model-specific HAIR also embeds a 512-by-512 DXT1-sized texture with format word 0x0600aae4, exported as base.dds.



For a reconstruction, the verified elements are the authored maps, baked per-hair records, solver stages, timestep and constraint parameters, and the three geometry types. Exact constraint equations, mass distribution, collision response, map sampling and shell/ribbon blending require instruction-level or runtime verification before a recreation can claim to match the game.





## Recovering the attachment points



Every baked hair identifies three u16 vertex indices at record offsets 0x2a, 0x2c and 0x2e. Across both hair files, all 6,880 triples match triangles in the corresponding pet model's first primitive. Let A and B be the floats at 0x10 and 0x14. The three vertices receive barycentric weights (1 - A - B, B, A). Interpolating vertex positions with those weights reconstructs the root in the model's rest pose.



The floats at 0x18 and 0x1c contain the root's fur-map UV. Interpolating the triangle's UV attribute with semantic ID 0xdeeff4cc reproduces both values. The largest absolute discrepancy was 1.79e-7 across both files. The main color UV is a different stream. tools/hair_roots.py checks the triangle and UV evidence for every record and writes a roots.ply point cloud next to each record dump. Each PLY contains 3,440 rest-pose XYZ and UV pairs.



## Solver control flow



The generated fur_spu.asm is a headless IDA disassembly of the named fur routines loaded at job address zero. The entry point checks independent job control words before applying each constraint family. Branches at 0xbaec, 0xbb60 and 0xbbd0 skip stiffness, clumping and position processing respectively. When position processing is enabled, UpdatePositionConstraints runs once. The loop from 0xbc48 through 0xbcdc calls ApplyPositionConstraintsWithMass, increments the counter, and branches back while the unsigned iteration count at control-block offset 0x18 exceeds the completed count. ApplyHairData follows the loop. This distinguishes the ribbon solver's position iterations from the separate Verlet stage's iteration setting.



## Blender coat



Open converted/EyePet-fur.blend in Blender 5.3 and play frames 0 through 8 for the walk. EyePet | Fur is an editable Curves object. Its Geometry Nodes modifier attaches each strand to three vertices on Mesh_0 and rotates its shape with the animated triangle. The groom keeps the 3,440 recovered guide roots and scatters additional strands by surface area. The shell and ribbon masks define the coat edges. Nearby guides set the local length, with short fibers beneath the longer coat. The strand lengths use the float at record offset 0x20 as an artistic length proxy. Sweep, taper, density and chestnut colors are Blender reconstruction choices. The scene uses skin-driven motion without the game’s independent Verlet or ribbon dynamics. The GLB and Blender scene share eye textures baked from the original eye white and iris maps. The eye caps sit slightly behind the lids.



blender/blender_fur.py builds the packed project and camera render. A check after reopening the saved project compared all 141,325 evaluated roots with their barycentric skin positions at frames 0, 1, 4 and 8. The largest discrepancy at float32 precision was zero.
