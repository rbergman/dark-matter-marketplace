# Bevy ECS

Check Cargo.lock and the enabled features. Follow the [migration guides](https://bevy.org/learn/migration-guides/0-19-to-0-20/) in order for each crossed minor. The example targets [bevy_ecs 0.20.1](https://docs.rs/bevy_ecs/0.20.1/bevy_ecs/). Keep existing projects on their selected API until an upgrade is requested.

## Pick the delivery contract

- Use a component for state tied to an entity and a resource for shared state. Use narrow query filters. When two mutable queries overlap, prove disjointness or sequence access through a ParamSet.
- Use a Message for buffered delivery. In an App, register the type with add_message, write with MessageWriter::write and read with MessageReader::read. Readers have independent cursors. Schedule producers before consumers when same-tick visibility matters. Messages expire during buffer maintenance. Persist durable facts separately.
- Use an Event with an observer for a triggered reaction. World::trigger runs observers immediately. Commands::trigger waits for commands to apply. Guard against recursive triggers. See [observers](https://docs.rs/bevy_ecs/0.20.1/bevy_ecs/observer/index.html).
- A Changed filter tracks mutable access, even if the value stayed equal. Compare before writing when downstream work is expensive. Check the point where deferred commands become visible before reading spawned or removed entities.

## Headless regression

In a bare World supply message storage explicitly. Run the same schedule twice to catch duplicate delivery. This short probe omits application lifecycle and buffer rotation. In an app also test pause, missed ticks and state re-entry.

```rust
use bevy_ecs::prelude::{Message, MessageReader, Messages, ResMut, Resource, Schedule, World};

#[derive(Message)]
struct Pickup(u32);

#[derive(Default, Resource)]
struct Score(u32);

fn collect(mut items: MessageReader<Pickup>, mut score: ResMut<Score>) {
    for item in items.read() {
        score.0 += item.0;
    }
}

#[test]
fn consume_once() {
    let mut world = World::new();
    world.init_resource::<Messages<Pickup>>();
    world.init_resource::<Score>();
    assert!(world.write_message(Pickup(3)).is_some());
    let mut schedule = Schedule::default();
    schedule.add_systems(collect);
    schedule.run(&mut world);
    schedule.run(&mut world);
    assert_eq!(world.resource::<Score>().0, 3);
}
```
