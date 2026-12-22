# New 3D presets (v4)

These are original, parameterised examples, not 25 independent engines. All use the shared advanced geometry builder and 24 mask shaders. Call the same factory as v3.

| Preset | Geometry / behaviour | Shader |
|---|---|---|
| `wind_gust` | Long swept air ribbons with directional dust | `wind_streak.gdshader` |
| `tornado` | Widening corkscrew funnel and drifting debris | `wind_funnel.gdshader` |
| `air_blade` | Travelling crescent of compressed air | `air_edge.gdshader` |
| `wind_dash` | Fast swept parallel trails | `dash_ribbon.gdshader` |
| `air_burst` | Expanding pressure rings and radial streaks | `pressure_wave.gdshader` |
| `sandstorm` | Dust funnel with warm scattering bands | `sand_haze.gdshader` |
| `fire_tornado` | Twisting flame ribbons | `flame_ribbon.gdshader` |
| `flame_breath` | Expanding cone of curved flames | `flame_cone.gdshader` |
| `ice_lance` | Travelling faceted crystal lance | `ice_facets.gdshader` |
| `blizzard` | Spiralling snow ribbons and particles | `snow_stream.gdshader` |
| `chain_lightning` | Branching arcs across supplied endpoints | `electric_filament.gdshader` |
| `electric_storm` | Multiple timed branching ground strikes | `storm_flash.gdshader` |
| `water_jet` | Curved water stream and droplets | `water_stream.gdshader` |
| `tidal_wave` | Moving arched wave front with foam bands | `water_crest.gdshader` |
| `earth_eruption` | Rising rocky prisms and dust | `stone_cracks.gdshader` |
| `nature_roots` | Branching growing vines | `vine_growth.gdshader` |
| `portal_gate` | Vertical swirling portal with a rim | `portal_swirl.gdshader` |
| `teleport_blink` | Paired origin and destination rings | `blink_bands.gdshader` |
| `gravity_implosion` | Inward spiral trails and collapsing shell (not refraction) | `gravity_lens.gdshader` |
| `ward_dome` | Fresnel-like cellular energy dome | `ward_hex.gdshader` |
| `solar_flare` | Radial golden light rays | `solar_rays.gdshader` |
| `life_drain` | Pulses flowing from target toward caster | `drain_pulse.gdshader` |
| `elemental_serpent` | Animated abstract segmented energy serpent | `serpent_scales.gdshader` |
| `meteor_shower` | Staggered falling streaks and impacts | `meteor_tail.gdshader` |
| `homing_missiles` | Multiple curved missiles to supplied target; no live homing logic | `electric_filament.gdshader` |

The fifteen original presets remain available. The advanced `chain_lightning` accepts `chain_points: Array[Vector3]` in world coordinates; if absent it demonstrates a synthetic chain. `homing_missiles` is a fixed-target visual trajectory; gameplay can supply moving endpoints in an adapted implementation. No damage, AI, navigation or true volumetric fluid simulation is included.
