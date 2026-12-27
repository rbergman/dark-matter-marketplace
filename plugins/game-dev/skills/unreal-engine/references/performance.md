# Unreal frame time and hitches

Find the cause before changing code. The causes and fixes come from one UE 5.9 C++ driving game on Apple Silicon. Most were measured. The camera fix was simulated and judged by eye. Numbers show scale, not targets. The limits at the end apply.

## Set up the measurement

1. **Record real play.** Log frame-time percentiles, counts of frames over 33 and 50 ms, and machine load when a session ends. A scripted run shows what it was built to show. Player logs show what players get.
2. **Make a repeatable run that plays the game.** Moving, fighting and spawning, for as long as a real session. A parked run with one enemy held about 119 fps. Real fights on the same project fell from about 119 to 39 fps as kills built up. The parked run had no kills, so it could not show that cost.
3. **Run it on the map players use, and confirm the map in the log.** A scripted launch can open the project's default map instead. Here that map computed terrain heights with a costly formula, while the shipped map read them from a table. Enemy AI cost 0.30 ms a frame on one and 0.04 ms on the other, so the first profile pointed at the wrong code.
4. **Capture with the CSV profiler:** `-csvCaptureFrames=<n> -csvGpuStats -ExitAfterCsvProfiling`. Capture starts at launch, so ask for enough frames and drop the startup rows. Use a Development or Test build. Read `GameThreadTime`, `RenderThreadTime` and `GPUTime` first. A long render thread is often waiting, so check the wait rows before blaming it.
5. **Use Unreal Insights for one spike:** `-trace=cpu,frame,bookmark -statnamedevents`. The extra events cost time, so take totals from an untraced run.
6. **Sample call stacks for work spread over many small calls.** On macOS, `sample <pid> 15 1 -mayDie -file <path>` needs no code change and records every thread, including ones that are only waiting. Read the thread named `GameThread`, not the process main thread, and leave out wait calls. Then total each function over all its callers. Sampling slows the game, so take timings from another run. Check that the sample shows the fight and not a loading screen.
7. **Control the machine.** Record load with every number. Compiles, other GPU apps and other agents change results. Compare runs from the same session in the order off, on, on, off. The gap between equal runs is the least noise you have. Treat a smaller difference as unproven. Here it reached 0.7 ms of GPU time.
8. **Say what the run cannot see:** sound (`-nosound` hides sound loading), the display, driving style, packaged content, slower hardware.

## Prove the cause

- **Plot cost over the session.** A flat cost, a cost that climbs and a single spike have different causes. For a climb, fit the cost against counts of live, dead and sleeping actors.
- **Switch the suspect off before fixing it.** Remove the whole suspect and run the same fight. Dead cars looked like about 1.3 ms of GPU growth. Removing every one saved nothing measurable, so the planned fix was dropped. The test could have missed about 0.3 to 0.4 ms, and the growth is still unexplained.
- **Check that the switch worked, and stop the run if it did not.** Turning dust off left its instance pools allocated, and the instance count showed it. In another trial, a script converted 0 of 57 meshes and the timed runs went ahead anyway. Make the script count its results, and look for the feature's own passes in the capture.
- **Use passes that do not depend on the scene as a control.** If sky or post-processing also got slower between two runs, the machine changed, not the scene.
- **A counter that rises is not a cost.** A fight with about 10,300 GPU scene instances cost no more GPU time than the same fight with about 2,900.

## Common causes, in the order worth checking

| Symptom | Check | Fix that worked |
|---|---|---|
| Game thread climbs as physics actors pile up | Does custom code add forces every physics step? That keeps a body awake for good, and a contact island wakes as one. | Let settled bodies sleep and skip their tick and forces. Wake on a hit. Game thread late in a fight fell from about 7–11 ms to 4–5 ms, together with the next row. |
| `SyncBodies` or `UpdateOverlaps` is high | `GetGenerateOverlapEvents()` on moving shapes. Each welded shape queries on every move, even if nothing listens. | `SetGenerateOverlapEvents(false)` where nothing reads overlaps. Both components need the flag, so first check trigger volumes, pickups and Blueprint events on the other actor. |
| `SyncBodies` is high and stacks show `UpdateNavigationData` | Does the game use Unreal navigation at all? Moving components report to it by default. | If nothing uses it, call `UNavigationSystemV1::SetUpdateNavOctreeOnComponentChange(false)` when play starts. `SyncBodies` with four enemies fell from about 0.75–1.4 ms (one run) to 0.2–0.3 ms (two runs), on a busy machine. The whole game thread was too noisy to show the gain. The switch is process-wide, so a map whose navmesh changes at run time, including by dynamic modifiers, must turn it back on. |
| Spike the first time something happens | `FlushAsyncLoading` in the log on that frame. Look at the first shot, impact, death, UI sound and enemy of each type. | Load the assets behind the loading screen and hold hard references. Fail a check if the log shows a flush after play starts. |
| Spike when enemies arrive | Several actors spawned on one frame. Preloading does not help when the cost is building components. | Spawn them a short time apart (0.1 s here). Worst game-thread frame fell from about 16 ms to 8–10 ms. |
| Spike on first damage or change | Per-asset setup done lazily: splitting sections, matching collision, loading materials. | Do it once per asset at load and share it. First dents fell from 7–13 ms to 2–4 ms. |
| Several rebuilds in a row | One event marks a mesh dirty over many ticks or contacts. | Mark dirty and rebuild once at the end of the tick. |
| GPU-bound at rest | `GPUTime` by pass, at the shipping quality level. | Cut the largest pass the player will not miss. Volumetric clouds took 3.6 ms and became a sky dome. Lumen from Epic to High saved about 1.2 ms. |
| Base pass and prepass high in open terrain | Draw distance and LODs of scattered meshes. | Halving the grass distance from 700 m to 350 m cut those passes from 4.2 to 2.7 ms. |
| Motion looks jerky at a good frame rate | Spring arm lag. Its result depends on step length, so uneven frames shift the target. | Lower `CameraLagMaxTimeStep` to 1/200 s, with `bUseCameraLagSubstepping` on. The camera also trails farther behind, so a person must judge it. |

## Engine systems to try before writing your own

Spike the engine system on the smallest real case and measure it against the simple custom version. Prefer the engine when it carries edge cases you would otherwise own: threading, streaming, platform limits, tooling and debug views. Unlike the table above, these rows are candidates. Only Nanite has a measured comparison in the source game.

| Need | Engine system | Check first |
|---|---|---|
| Load what a mode needs before play | Asset Manager with primary asset types and bundles, `FStreamableManager`, soft references | Hand-written preload lists miss new content. In the source game, a new gun loaded mid-fight for this reason. With `FStreamableManager`, hold the handle or the assets can unload. Primary assets loaded through the Asset Manager stay until you unload them. |
| Less work for far or unimportant actors | Significance Manager, tick intervals, component sleep | The manager only ranks. You still decide what each level turns off. |
| Smoke, dust, sparks and debris | Niagara, with pooling, scalability and effect types | Niagara assets are authored in the editor. Check that your workflow can edit and review them. |
| Many copies of one mesh | Instanced static meshes with per-instance custom data | Decide what happens to unused instances, and measure before assuming that they cost anything. |
| Grass and small rocks on a Landscape | Landscape Grass, PCG, Nanite meshes | Needs a Landscape or a PCG setup. Test cull distance and density scaling on the target GPU. Nanite Foliage is a separate feature and is off by default in 5.9 (`r.Nanite.Foliage`). |
| Large worlds | World Partition with HLOD | A fixed map that fits in memory may not need it. |
| Shader stalls on first use | PSO precaching (`r.PSOPrecaching`) | Behavior depends on platform and RHI. Test a clean install, because caches hide the stall. |
| Quality options and slower machines | Scalability groups and Game User Settings, dynamic resolution where the platform supports it | Confirm the applied values in the packaged log. |
| Many animated characters | Animation Budget Allocator, update rate optimization | No use for rigid vehicles. |
| Hundreds of simple agents | Mass | The MassGameplay, MassAI and MassCrowd plugins are marked experimental in 5.9. A handful of complex enemies will not pay for the change. |

**Nanite is not a free win for low-poly art.** Enabling it on 57 props, rocks and grass patches (the grass had 238 to 602 triangles) saved nothing and looked the same. The mesh passes together rose from about 1.9 to 2.4 ms: the base pass and prepass fell by about 0.4 ms, shadow depths rose by about 0.2 ms, and Nanite's own passes added about 0.6 ms. Both Nanite runs were slower over the whole frame too, but by little more than the noise. Few buildings were in view. Test it on dense meshes, where it has more to save. Three facts help the test:

- Nanite is a saved setting on each static mesh, and its material needs the Nanite usage flag. Meshes copied in as finished `.uasset` files keep the setting they came with.
- `landscape.RenderNanite` switches the Landscape alone. If only the terrain shows a fault, do not turn off `r.Nanite` for the whole game.
- `StaticMeshEditorSubsystem` was not available in a Python commandlet. A full editor started with `-ExecutePythonScript=<file>` had it.

**Keep your own when the engine solves a different problem, and write down why.** Three examples from the source game:

- Vehicle physics: the Chaos Vehicles plugin simulates a drivetrain and grip, and the design needed arcade drifting. The plugin is also marked experimental in 5.9.
- Enemy drivers: navigation path following gives a velocity or movement input, not throttle and steering.
- AI decisions: a pure C++ state machine stayed deterministic and testable without the engine, which the team valued more than StateTree's tools.

Check the plugin's `.uplugin` file for beta or experimental flags in your engine version before you depend on it.

## Before calling it fixed

- Test the wake paths of anything that sleeps: hit, shove, neighbor in contact, and a hit on the frame it falls asleep. Reviews found lost kicks and pairs that kept each other awake.
- Repeat a preload check after a restart or map reload. Assets can return at new addresses, so key caches by path.
- New content bypasses old preload lists. Keep the no-flush check in the regular suite.
- Show visual trades as before and after pictures and let the owner pick.
- Confirm scalability changes in the packaged log. Saved user settings can override project defaults.
- Treat fast development hardware as the top of the range. Keep headroom instead of stopping at 60 fps, and add quality options when a slower target shows the need.

## Limits of this evidence

One game, one GPU family, mostly single runs, many from an editor build with `-game -RenderOffscreen`. Nanite was off except in its own test. The sleeping-body, overlap, spaced-spawn, dead-car and GPU scene instance numbers came from the project's older default map, so their size may differ on the shipped one. Recheck engine behavior against your version's source, and measure before copying any fix.
