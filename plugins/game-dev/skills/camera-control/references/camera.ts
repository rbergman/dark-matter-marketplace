// camera-control reference sketch: a pure target ("where it wants to be") eased by a separate mover
// ("how it gets there"); zoom as a product of named factors; combat framing; an aim lead on its own
// clock; shake only at apply; one pair of conversions. From an unreleased prototype's src/view/camera.ts and
// src/app/focus.ts, and redshifted src/rendering/camera-math.ts (2026-10-12). Heading-follow is not in
// either game: UNSOURCED, marked below. Strict TS, no dependencies. Adapt; don't import.

export interface Pt {
  x: number;
  y: number;
}

/** What the game wants this frame. Pure: built from sim state, never from the camera's own state. */
export interface CameraTarget extends Pt {
  zoom: number;
  /** Points that must stay on screen (every threat that has the player in range). */
  frame: readonly Pt[];
  /** Radians; used only in heading-follow mode. */
  heading: number;
}

/** Fraction of the gap closed this frame at `rate` per second, at any frame rate. */
export function damp(rate: number, dt: number): number {
  return 1 - Math.exp(-rate * dt);
}

/**
 * Exact critically damped spring (redshifted's springDamperExact; Daniel Holden, "Spring-It-On").
 * Carries velocity, so kicks and zoom pulses can be impulses. `halflife` in seconds is the tuning unit.
 */
export function spring(pos: number, vel: number, goal: number, halflife: number, dt: number): [number, number] {
  const y = halflife > 1e-5 ? (2 * Math.LN2) / halflife : 100;
  const j0 = pos - goal;
  const j1 = vel + j0 * y;
  const e = Math.exp(-y * dt);
  return [e * (j0 + j1 * dt) + goal, e * (vel - j1 * y * dt)];
}

export interface CameraSettings {
  /** Player's base zoom multiplier. Redshifted's slider spans 0.5625..1.25, default 0.75. */
  baseZoom: number;
  /** Follow halflife, s. Redshifted's "lag" slider spans 0.02..0.25. */
  halflife: number;
  /** 'north' (default) or 'heading' (UNSOURCED: rotate with the player). */
  orient: 'north' | 'heading';
  /** 0..1, already 0 under reduced motion (settings-and-persistence resolves it). */
  shake: number;
}

/** HUD margins, px: a framed point stays clear of them. Corpus values (the prototype). */
const MARGIN_X = 120;
const MARGIN_Y = 150;
const POINT_PAD = 40;
/** The framing floor: sized from the LONGEST threat range on the SMALLEST supported window. */
const ZOOM_FLOOR = 0.4;

export class Camera {
  x = 0;
  y = 0;
  zoom = 1;
  angle = 0;
  w = 1;
  h = 1;
  /** Wheel offset on top of the base zoom, multiplicative. The prototype clamps 0.45..1.8. */
  userZoom = 1;
  private vx = 0;
  private vy = 0;
  private trauma = 0;
  private sx = 0;
  private sy = 0;
  private shakeTime = 0;

  constructor(private readonly settings: () => CameraSettings) {}

  /** New run, respawn, teleport: no spring from the last position. */
  snap(p: Pt): void {
    this.x = p.x;
    this.y = p.y;
    this.vx = this.vy = 0;
  }

  /** A velocity impulse (recoil kick): the spring carries it, the target doesn't move. */
  kick(dx: number, dy: number): void {
    this.vx += dx;
    this.vy += dy;
  }

  addTrauma(a: number): void {
    this.trauma = Math.min(1, this.trauma + a);
  }

  /**
   * `dt` is 0 while paused or in hit-stop; the caller decides. `shakeDt` lets trauma keep decaying
   * through a hit-stop (redshifted passes the un-hit-stopped dt); paused, both are 0 and the shake
   * holds still. `noise(channel, t)` in -1..1, seeded (game-feel); `t` is the shake clock, not wall time.
   */
  follow(t: CameraTarget, dt: number, noise: (ch: number, t: number) => number, shakeDt = dt): void {
    const s = this.settings();
    [this.x, this.vx] = spring(this.x, this.vx, t.x, s.halflife, dt);
    [this.y, this.vy] = spring(this.y, this.vy, t.y, s.halflife, dt);
    // Same width of world on a phone and an ultrawide (the prototype's screen factor).
    const screen = Math.min(1.4, Math.max(0.6, Math.min(this.w, this.h * 1.6) / 1440));
    let z = t.zoom * s.baseZoom * this.userZoom * screen;
    for (const p of t.frame) z = Math.min(z, this.fit(t, p)); // fit only ever caps the zoom
    this.zoom += (z - this.zoom) * damp(1.6, dt); // zoom eases slower than position, on purpose
    if (s.orient === 'heading') {
      // UNSOURCED. Shortest arc, eased slowly; the view rotates so the player's heading points up.
      const goal = -t.heading - Math.PI / 2;
      const d = Math.atan2(Math.sin(goal - this.angle), Math.cos(goal - this.angle));
      this.angle += d * damp(2, dt);
    } else this.angle = 0;
    this.trauma = Math.max(0, this.trauma - shakeDt); // ~1 s from full; see game-feel's budgets
    const amp = 15 * this.trauma * this.trauma * s.shake;
    this.shakeTime += shakeDt;
    this.sx = amp * noise(0, this.shakeTime);
    this.sy = amp * noise(1, this.shakeTime);
  }

  /** Largest zoom keeping `p` on screen around `c`, clear of the HUD; never below the floor. */
  private fit(c: Pt, p: Pt): number {
    let dx = Math.abs(p.x - c.x);
    let dy = Math.abs(p.y - c.y);
    if (this.angle !== 0) {
      // A rotated view: fit the point's distance in screen axes (either axis can carry it).
      const r = Math.hypot(dx, dy);
      dx = dy = r;
    }
    return Math.max(ZOOM_FLOOR, Math.min((this.w / 2 - MARGIN_X) / (dx + POINT_PAD), (this.h / 2 - MARGIN_Y) / (dy + POINT_PAD)));
  }

  /**
   * What is on screen, in world units: centre, half extents in SCREEN axes, and the rotation. The input to
   * fair fire (test points with `inView`, never with a box) and the sim's per-player view.
   */
  view(): View {
    return { x: this.x, y: this.y, hw: this.w / 2 / this.zoom, hh: this.h / 2 / this.zoom, angle: this.angle };
  }

  /**
   * An axis-aligned box around the rotated screen: for CULLING only. It covers off-screen corners, so
   * using it for fair fire would let ships the player never saw count as seen.
   */
  bounds(): { x: number; y: number; hw: number; hh: number } {
    const { hw, hh } = this.view();
    const c = Math.abs(Math.cos(this.angle));
    const s = Math.abs(Math.sin(this.angle));
    return { x: this.x, y: this.y, hw: hw * c + hh * s, hh: hw * s + hh * c };
  }

  /**
   * World -> screen. Unshaken by default: screen-pinned HUD (edge arrows, compass) never takes the shake.
   * Pass `shaken` for a marker drawn on a world object, so it moves with the shaken picture.
   */
  toScreen(p: Pt, shaken = false): Pt {
    const c = Math.cos(this.angle);
    const s = Math.sin(this.angle);
    const dx = (p.x - this.x) * this.zoom;
    const dy = (p.y - this.y) * this.zoom;
    const ox = shaken ? this.sx : 0;
    const oy = shaken ? this.sy : 0;
    return { x: dx * c - dy * s + this.w / 2 + ox, y: dx * s + dy * c + this.h / 2 + oy };
  }

  /** Screen -> world, shake excluded (redshifted's screenToWorld): shake must never move the aim point. */
  toWorld(p: Pt): Pt {
    const c = Math.cos(this.angle);
    const s = Math.sin(this.angle);
    const dx = (p.x - this.w / 2) / this.zoom;
    const dy = (p.y - this.h / 2) / this.zoom;
    return { x: this.x + dx * c + dy * s, y: this.y - dx * s + dy * c };
  }
}

export interface View extends Pt {
  hw: number;
  hh: number;
  angle: number;
}

/** Is `p` on screen? Rotates into screen axes, so heading mode stays exact. `grow` 1.15 = fair fire's margin. */
export function inView(v: View, p: Pt, grow = 1): boolean {
  const c = Math.cos(v.angle);
  const s = Math.sin(v.angle);
  const dx = p.x - v.x;
  const dy = p.y - v.y;
  return Math.abs(dx * c - dy * s) < v.hw * grow && Math.abs(dx * s + dy * c) < v.hh * grow;
}

/**
 * The look-toward-aim offset, on its own slow clock (the prototype's AimLead). Frozen while paused, and while
 * the pointer is outside the window unless the last device is a pad: a pointer that re-enters elsewhere
 * would otherwise yank the view.
 */
export class AimLead implements Pt {
  x = 0;
  y = 0;

  update(from: Pt, aim: Pt, frozen: boolean, dt: number): void {
    if (frozen) return;
    const k = damp(1.6, dt);
    this.x += (Math.max(-110, Math.min(110, (aim.x - from.x) * 0.15)) - this.x) * k;
    this.y += (Math.max(-110, Math.min(110, (aim.y - from.y) * 0.15)) - this.y) * k;
  }
}
